/**
 * Installs a new base — a deobfuscated official loader — and its sources
 * (docs/UPGRADING.md, on the `upstream` branch):
 *
 *   node tools/new-base.mjs <version> <runnable.swf> --upstream <official loader.swf> [--names <dir>]
 *
 * 1. base/<version>/loader.swf ← runnable.swf, renumbered: each character
 *    keeps the id it had in the previous base (tools/ids.mjs; ids.json: the
 *    runnable's ids that changed), so src/assets/ and src/timeline/ keep their
 *    files and only what Ankama changed differs (and names/ ← --names dir);
 * 2. FFDec export of it, line endings LF, accessors made recompilable
 *    (tools/deob/src/source-accessors.ts), the declarations FFDec adds or not
 *    from one export to the next dropped (lib.mjs: drop_inherited_declarations);
 * 3. the previous base's hand fixes carried over: the previous base is
 *    exported the same way, and wherever src/ differs from that export (a
 *    decompiler artifact fixed by hand), the change is merged into the new
 *    export (git merge-file); conflicts are listed;
 * 4. compiles every file to list what the decompiler got wrong;
 * 5. src/ ← the export, in the repo's layout (classes/, timeline/…);
 * 6. src/assets/ ← the new base's graphics (tools/assets.mjs); a graphic
 *    edited for the previous base is carried over when Ankama left it as it
 *    was; new/ graphics are kept; the others are listed;
 * 7. src/timeline/… ← the new base's sprites, buttons and texts as JSON
 *    (tools/sprites.mjs); the edits of one edited for the previous base are
 *    merged into it (git merge-file); conflicts and sprites gone are listed;
 * 8. retro.json → this version; base/<previous>/ removed: in the commit, git
 *    pairs its files with base/<version>/'s (renames) and shows only what
 *    changed, not every line of a new folder.
 *
 * The current version again (a rule added to the deobfuscator, the base
 * cleaned again: tools/deob/src/reclean.ts) is a new base like another: the
 * previous one is the base it replaces, and its hand fixes are carried over.
 *
 * Fix those files by hand (they're few: 2 for 1.49.5), until
 * `node tools/build.mjs --full` passes, then record the baseline:
 * `node tools/manifest.mjs <version> --upstream <official loader.swf>`.
 */
import { execFileSync, spawnSync } from "node:child_process";
import { copyFileSync, cpSync, existsSync, mkdirSync, readFileSync, readdirSync, renameSync, rmSync, writeFileSync } from "node:fs";
import { dirname, join, relative, resolve, sep } from "node:path";
import { ROOT, SRC, compileErrors, config, drop_inherited_declarations, ffdec, fromFfdec, sourceFiles } from "./lib.mjs";
import { ASSETS, assetFiles, assetHash, changedAssets, exportGraphics, extract } from "./assets.mjs";
import { carrySprites, changedSprites, extractSprites } from "./sprites.mjs";
import { describe, idsJson, keepIds, renumber } from "./ids.mjs";
import { parseSwf, writeSwf } from "./deob/src/swf.ts";

const args = process.argv.slice(2);
const opt = (k) => (args.includes(k) ? args[args.indexOf(k) + 1] : undefined);
const [version, runnable] = args;
const upstream = opt("--upstream");
if (!version || !runnable || !upstream) {
  console.error("usage: node tools/new-base.mjs <version> <runnable.swf> --upstream <official loader.swf> [--names <dir>]");
  process.exit(2);
}
const cfg = config();
const dir = join(ROOT, "base", version);
// The previous base: retro.json's, the one src/ was exported from (the same version installed again: put aside first).
const previous = cfg.version;
const previous_dir = join(ROOT, "base", previous);
const previous_manifest = existsSync(join(previous_dir, "manifest.json")) ? JSON.parse(readFileSync(join(previous_dir, "manifest.json"), "utf8")) : undefined;
// Put aside: base/<previous>/ is replaced (the same version) or removed at the end.
let previousLoader = join(previous_dir, "loader.swf");
if (existsSync(previousLoader)) {
  mkdirSync(join(ROOT, ".tmp"), { recursive: true });
  copyFileSync(previousLoader, join(ROOT, ".tmp", "base-previous.swf"));
  previousLoader = join(ROOT, ".tmp", "base-previous.swf");
}
mkdirSync(dir, { recursive: true });
if (existsSync(previousLoader)) {
  // Each character keeps its id (tools/ids.mjs): its files in src/ keep their names.
  const swf = parseSwf(readFileSync(runnable));
  const ids = keepIds(parseSwf(readFileSync(previousLoader)), swf);
  writeFileSync(join(dir, "loader.swf"), writeSwf(renumber(swf, ids.map)));
  writeFileSync(join(dir, "ids.json"), idsJson(ids.map));
  console.log(describe(ids));
} else copyFileSync(runnable, join(dir, "loader.swf"));
// Names, keys sorted: the same ids at the same lines from one base to the next (deob.ts sorts them by votes).
if (opt("--names") && resolve(opt("--names")) !== join(dir, "names")) {
  mkdirSync(join(dir, "names"), { recursive: true });
  for (const f of readdirSync(opt("--names"))) {
    const from = join(opt("--names"), f), to = join(dir, "names", f);
    if (!f.endsWith(".json")) { copyFileSync(from, to); continue; }
    const json = JSON.parse(readFileSync(from, "utf8"));
    writeFileSync(to, JSON.stringify(Object.fromEntries(Object.entries(json).sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0))), null, 1) + "\n");
  }
}
console.log(`base/${version}/loader.swf installed`);

/** FFDec export of a base (its layout), LF, accessors made recompilable: what src/ starts from. */
function exportSources(loader, tmp) {
  rmSync(tmp, { recursive: true, force: true });
  const exp = ffdec(cfg, ["-export", "script", tmp, loader]);
  if (!exp.ok) { console.error(exp.log); process.exit(1); }
  const exported = join(tmp, "scripts");
  for (const f of sourceFiles(exported)) {
    const p = join(exported, f);
    const s = readFileSync(p, "utf8");
    if (s.includes("\r\n")) writeFileSync(p, s.replace(/\r\n/g, "\n"));
  }
  execFileSync(process.execPath, [join(ROOT, "tools/deob/src/source-accessors.ts"), loader, join(exported, "__Packages")], { stdio: "inherit" });
  drop_inherited_declarations(join(exported, "__Packages"));
  return exported;
}

const tmp = join(ROOT, ".tmp", "export");
const exported = exportSources(join(dir, "loader.swf"), tmp);
const files = sourceFiles(exported);

// The previous base's hand fixes: src/ against that base's own export.
const carried = [], conflicts = [], gone = [];
if (existsSync(previousLoader)) {
  const oldTmp = join(ROOT, ".tmp", "export-previous");
  const old = exportSources(previousLoader, oldTmp);
  for (const f of sourceFiles(old)) {
    const mine = join(SRC, fromFfdec(f));
    if (!existsSync(mine)) continue;
    const fixed = readFileSync(mine, "utf8").replace(/\r\n/g, "\n");
    if (fixed === readFileSync(join(old, f), "utf8")) continue;
    const target = join(exported, f);
    if (!existsSync(target)) { gone.push(fromFfdec(f)); continue; }
    const fixedCopy = join(oldTmp, "fixed.as");
    writeFileSync(fixedCopy, fixed);
    // Their side: the new export; base: the previous export; ours: the fix.
    const m = spawnSync("git", ["merge-file", "-L", `base ${version}`, "-L", `base ${previous}`, "-L", "hand fix", target, join(old, f), fixedCopy]);
    (m.status === 0 ? carried : conflicts).push(fromFfdec(f));
  }
  rmSync(oldTmp, { recursive: true, force: true });
  console.log(`hand fixes of base ${previous}: ${carried.length} carried over` +
    (conflicts.length ? `, ${conflicts.length} with conflicts (<<<<<<< markers) to resolve:\n${conflicts.map((f) => `  src/${f}`).join("\n")}` : "") +
    (gone.length ? `\n  files gone in ${version}: ${gone.join(", ")}` : ""));
}

// What doesn't compile back: decompiler artifacts to fix by hand.
const out = join(ROOT, ".tmp", "full.swf");
const r = ffdec(cfg, ["-onerror", "ignore", "-importScript", join(dir, "loader.swf"), out, exported]);
const errors = compileErrors(r.log).map((e) => e.replace(/file: (.+)$/, (_, f) => `file: src/${fromFfdec(relative(exported, f).split(sep).join("/"))}`));
rmSync(out, { force: true });

// Graphics edited for the previous base (and new ones): kept aside, src/ is replaced.
const keptAssets = join(ROOT, ".tmp", "assets-kept");
rmSync(keptAssets, { recursive: true, force: true });
const editedAssets = [];
if (existsSync(ASSETS) && previous_manifest) {
  for (const f of changedAssets(previous_manifest)) {
    mkdirSync(dirname(join(keptAssets, f)), { recursive: true });
    copyFileSync(join(ASSETS, f), join(keptAssets, f));
    if (!f.startsWith("new/")) editedAssets.push(f);
  }
}

// Sprites, buttons and texts edited for the previous base: kept aside too.
const editedSprites = previous_manifest
  ? changedSprites(previous_manifest).map((f) => ({ file: f, text: readFileSync(join(SRC, f), "utf8") }))
  : [];
if (editedSprites.length) {
  const keptSprites = join(ROOT, ".tmp", "sprites-kept");
  rmSync(keptSprites, { recursive: true, force: true });
  for (const { file, text } of editedSprites) { mkdirSync(dirname(join(keptSprites, file)), { recursive: true }); writeFileSync(join(keptSprites, file), text); }
}

// Into src/, in the repo's layout (tools/lib.mjs: classes/, timeline/…).
rmSync(SRC, { recursive: true, force: true, maxRetries: 5 });
for (const f of files) {
  const to = join(SRC, fromFfdec(f));
  mkdirSync(dirname(to), { recursive: true });
  renameSync(join(exported, f), to);
}
rmSync(tmp, { recursive: true, force: true });
console.log(`src/: ${files.length} files`);

// The new base's graphics and sprites, and the edits carried over (ids kept: the same files).
extract(cfg, join(dir, "loader.swf"));
const extracted = extractSprites(join(dir, "loader.swf"));
console.log(`src/timeline/: ${extracted.sprite} sprite.json, ${extracted.button} button.json, ${extracted.text} texts`);
const original = join(ROOT, ".tmp", "assets-previous");
if (editedAssets.length) exportGraphics(cfg, previousLoader, original);
const lostAssets = [];
if (existsSync(keptAssets)) {
  if (existsSync(join(keptAssets, "new"))) cpSync(join(keptAssets, "new"), join(ASSETS, "new"), { recursive: true });
  if (editedAssets.length) {
    // Carried over where the new base's is the previous one's (an SVG can't be merged).
    for (const f of editedAssets) {
      const same = existsSync(join(original, f)) && existsSync(join(ASSETS, f)) && assetHash(join(original, f)) === assetHash(join(ASSETS, f));
      if (same) copyFileSync(join(keptAssets, f), join(ASSETS, f));
      else lostAssets.push(f);
    }
    console.log(`graphics edited for base ${previous}: ${editedAssets.length - lostAssets.length} carried over` +
      (lostAssets.length ? `, ${lostAssets.length} changed or removed by Ankama in ${version}: redo them from .tmp/assets-kept/:\n${lostAssets.map((f) => `  ${f}`).join("\n")}` : ""));
  }
}
console.log(`src/assets/: ${assetFiles().length} files`);

// Sprites, buttons, texts: their edits merged into the new base's.
let spriteConflicts = [];
if (editedSprites.length) {
  const r = carrySprites(editedSprites, previousLoader, join(dir, "loader.swf"));
  spriteConflicts = r.conflicts;
  console.log(`sprites edited for base ${previous}: ${r.carried.length} carried over` +
    r.carried.filter((c) => c.note).map((c) => `\n  src/${c.to}${c.note}`).join("") +
    (r.conflicts.length ? `, ${r.conflicts.length} with conflicts (<<<<<<< markers) to resolve:\n${r.conflicts.map((c) => `  src/${c.to}${c.note}`).join("\n")}` : "") +
    (r.lost.length ? `\n${r.lost.length} gone in ${version} (redo them from .tmp/sprites-kept/):\n${r.lost.map((l) => `  ${l.file}: ${l.why}`).join("\n")}` : ""));
}
rmSync(original, { recursive: true, force: true, maxRetries: 5 });

const retro = JSON.parse(readFileSync(join(ROOT, "retro.json"), "utf8"));
writeFileSync(join(ROOT, "retro.json"), JSON.stringify({ ...retro, version }, null, 2) + "\n");
if (previous !== version && existsSync(previous_dir)) {
  rmSync(previous_dir, { recursive: true, force: true, maxRetries: 5 });
  console.log(`base/${previous}/ removed: base/${version}/ follows it`);
}

if (conflicts.length) console.log(`\n${conflicts.length} carried-over fix(es) in conflict: resolve the <<<<<<< markers in ${conflicts.map((f) => `src/${f}`).join(", ")}`);
if (spriteConflicts.length) console.log(`\n${spriteConflicts.length} carried-over sprite(s) in conflict: resolve the <<<<<<< markers in ${spriteConflicts.map((c) => `src/${c.to}`).join(", ")}`);
console.log(errors.length
  ? `\n${errors.length} file(s) to fix by hand, then run node tools/build.mjs --full:\n${errors.map((e) => `  ${e}`).join("\n")}`
  : "\neverything compiles");
console.log(`\nthen: node tools/manifest.mjs ${version} --upstream ${upstream}`);
if (!existsSync(upstream)) console.warn(`warning: ${upstream} doesn't exist`);
