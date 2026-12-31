/** Shared by the tools: configuration, paths, hashing, FFDec. */
import { spawnSync } from "node:child_process";
import { createHash } from "node:crypto";
import { existsSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
import { join, relative, resolve, sep } from "node:path";

export const ROOT = resolve(import.meta.dirname, "..");
export const SRC = join(ROOT, "src");

/**
 * retro.json (shared, in git) + retro.local.json (this machine's paths, not in
 * git); RETRO_FFDEC and RETRO_UPSTREAM_<PLATFORM> win (the Docker image's paths).
 */
export function config() {
  const shared = JSON.parse(readFileSync(join(ROOT, "retro.json"), "utf8"));
  const localFile = join(ROOT, "retro.local.json");
  const local = existsSync(localFile) ? JSON.parse(readFileSync(localFile, "utf8")) : {};
  const cfg = { ...shared, ...local, upstream: { ...shared.upstream, ...local.upstream } };
  // In the Docker image (./retro, retro.cmd), paths differ from the host's.
  if (process.env.RETRO_FFDEC) cfg.ffdec = process.env.RETRO_FFDEC;
  if (process.env.RETRO_OVERLAY) cfg.overlay = process.env.RETRO_OVERLAY;
  for (const platform of PLATFORMS) {
    const dir = process.env[`RETRO_UPSTREAM_${platform.toUpperCase()}`];
    if (dir) cfg.upstream[platform] = dir;
  }
  return cfg;
}

/**
 * The official client's platforms. Its files are the same on each (the
 * loader too), but not where they are: Linux and Windows keep them in
 * resources/ next to the executable, macOS in the app bundle's
 * Contents/Resources/ ("Dofus Retro.app", in /Applications/Ankama/Retro).
 * Paths inside a client (overlay/, a release) are written the Linux/Windows
 * way; clientPath() turns one into the platform's.
 */
export const PLATFORMS = ["linux", "windows", "mac"];
export const hostPlatform = () => ({ win32: "windows", darwin: "mac" })[process.platform] ?? "linux";
export const clientPath = (platform, rel) =>
  platform === "mac" && rel.startsWith("resources/") ? "Contents/Resources/" + rel.slice("resources/".length) : rel;

/** The packaged client (tools/package.mjs), a copy of the official one: on macOS, a .app (a bundle only with that name). */
export const distDir = (platform) => join(ROOT, "dist", platform, ...(platform === "mac" ? ["Dofus Retro.app"] : []));

/** The official client of a platform, as retro.local.json's upstream.<platform> sets it (macOS: the .app or its folder). */
export function upstreamDir(cfg, platform) {
  const dir = cfg.upstream?.[platform];
  if (platform === "mac" && dir && !dir.endsWith(".app") && existsSync(join(dir, "Dofus Retro.app"))) return join(dir, "Dofus Retro.app");
  return dir;
}

/** The base of a client version: the deobfuscated loader the sources come from. */
export function base(version) {
  const dir = join(ROOT, "base", version);
  if (!existsSync(join(dir, "loader.swf"))) throw new Error(`no base for ${version} (base/${version}/loader.swf)`);
  const manifest = JSON.parse(readFileSync(join(dir, "manifest.json"), "utf8"));
  return { dir, loader: join(dir, "loader.swf"), manifest };
}

export const sha256 = (file) => createHash("sha256").update(readFileSync(file)).digest("hex");

/** A source's hash, line endings aside (git may check them out as CRLF on Windows). */
export const sourceHash = (file) => createHash("sha256").update(readFileSync(file, "utf8").replace(/\r\n/g, "\n")).digest("hex");

/**
 * src/ layout ↔ the layout FFDec exports and imports. Ours keeps the root
 * readable; the build stages files in FFDec's layout to compile them.
 *
 *   classes/<pkg>/<Class>.as          __Packages/<pkg>/<Class>.as
 *   timeline/main/frame_N/…           frame_N/…                    (main timeline)
 *   timeline/init/<Export>.as         <Export>.as                  (#initclip of exported symbols)
 *   timeline/sprites/<id>[_<name>]/…  DefineSprite_<id>[_<name>]/…
 *   timeline/buttons/<id>/…           DefineButton2_<id>/…
 *   timeline/other/…                  anything else, as is
 */
const KINDS = [["sprites", "DefineSprite_"], ["buttons", "DefineButton2_"]];
export function toFfdec(rel) {
  if (rel.startsWith("classes/")) return "__Packages/" + rel.slice("classes/".length);
  for (const dir of ["timeline/main/", "timeline/init/", "timeline/other/"]) if (rel.startsWith(dir)) return rel.slice(dir.length);
  for (const [dir, prefix] of KINDS) if (rel.startsWith(`timeline/${dir}/`)) return prefix + rel.slice(`timeline/${dir}/`.length);
  return rel;
}
export function fromFfdec(rel) {
  if (rel.startsWith("__Packages/")) return "classes/" + rel.slice("__Packages/".length);
  for (const [dir, prefix] of KINDS) if (rel.startsWith(prefix)) return `timeline/${dir}/` + rel.slice(prefix.length);
  if (/^frame_\d+\//.test(rel)) return "timeline/main/" + rel;
  if (!rel.includes("/")) return "timeline/init/" + rel;
  return "timeline/other/" + rel;
}

/**
 * FFDec declares a class's members it uses (`var api;`), sometimes also those
 * an ancestor declares, sometimes not, from one export to the next. Such a
 * declaration compiles to nothing: dropped where an ancestor in <dir> (an
 * export's __Packages, or src/classes) declares the member, so that an export
 * is the same every time. Returns the number of lines dropped.
 */
export function drop_inherited_declarations(dir) {
  const classes = new Map();
  for (const f of sourceFiles(dir)) {
    const text = readFileSync(join(dir, f), "utf8");
    const header = /^class ([\w.]+)(?: extends ([\w.]+))?/.exec(text);
    if (!header) continue;
    const members = new Set([...text.matchAll(/^   (?:static )?(?:var (\w+)|function (?:[gs]et )?(\w+)\()/gm)].map((m) => m[1] ?? m[2]));
    classes.set(header[1], { file: f, text, parent: header[2], members });
  }
  let dropped = 0;
  for (const c of classes.values()) {
    const inherited = new Set();
    for (let a = classes.get(c.parent); a; a = classes.get(a.parent)) for (const m of a.members) inherited.add(m);
    const text = c.text.replace(/^   var (\w+);\r?\n/gm, (line, name) => (inherited.has(name) ? (dropped++, "") : line));
    if (text !== c.text) writeFileSync(join(dir, c.file), text);
  }
  return dropped;
}

/** Every source file, as a path relative to src/ with forward slashes. */
export function sourceFiles(dir = SRC) {
  const out = [];
  const walk = (d) => {
    for (const e of readdirSync(d, { withFileTypes: true })) {
      const p = join(d, e.name);
      if (e.isDirectory()) walk(p);
      else if (e.name.endsWith(".as")) out.push(relative(dir, p).split(sep).join("/"));
    }
  };
  walk(dir);
  return out.sort();
}

/** Runs FFDec (`ffdec` in the config: a .jar, run with java, or an executable such as ffdec-cli.exe). */
export function ffdec(cfg, args) {
  const tool = cfg.ffdec;
  if (!tool || !existsSync(tool)) throw new Error(`FFDec not found: set "ffdec" in retro.local.json (now: ${tool ?? "unset"})`);
  const [cmd, pre] = tool.endsWith(".jar") ? [cfg.java ?? "java", ["-jar", tool]] : [tool, []];
  // Both streams: FFDec logs compile errors on stderr, even when it exits 0 (-onerror ignore).
  const r = spawnSync(cmd, [...pre, ...args], { encoding: "utf8", maxBuffer: 1 << 28, stdio: ["ignore", "pipe", "pipe"] });
  return { ok: r.status === 0, log: `${r.stdout ?? ""}${r.stderr ?? ""}${r.error ? String(r.error) : ""}` };
}

/** FFDec's compile errors, one line each ("<message>, file: <path>"). */
export const compileErrors = (log) =>
  log.split("\n").filter((l) => l.includes("SEVERE:")).map((l) => l.replace(/.*SEVERE:\s*/, ""));

/**
 * `_root` read by name, as Ankama's compiler does: FFDec compiles a bare
 * `_root` inside a function to a preloaded register, which ignores
 * `_lockroot` — in the loader (loaded by preloader.swf) it's the preloader's
 * root, and nothing works (DofusCore attaches its clips there). `eval("_root")`
 * compiles to GetVariable "_root". Strings and comments are left alone.
 */
/** Where the expression starting at i ends: the first ; or newline outside strings and brackets. */
function statementEnd(code, i) {
  let depth = 0;
  for (; i < code.length; i++) {
    const c = code[i];
    if (c === '"' || c === "'") { let j = i + 1; while (j < code.length && code[j] !== c) j += code[j] === "\\" ? 2 : 1; i = j; continue; }
    if ("([{".includes(c)) depth++;
    else if (")]}".includes(c)) { if (depth === 0) return i; depth--; }
    else if ((c === ";" || c === "\n") && depth === 0) return i;
  }
  return i;
}

export function rootByName(code) {
  let out = "", i = 0;
  const n = code.length;
  while (i < n) {
    const c = code[i], d = code[i + 1];
    if (c === '"' || c === "'") {                       // string literal
      let j = i + 1;
      while (j < n && code[j] !== c) j += code[j] === "\\" ? 2 : 1;
      out += code.slice(i, j + 1); i = j + 1; continue;
    }
    if (c === "/" && d === "/") { const j = code.indexOf("\n", i); const e = j < 0 ? n : j; out += code.slice(i, e); i = e; continue; }
    if (c === "/" && d === "*") { const j = code.indexOf("*/", i + 2); const e = j < 0 ? n : j + 2; out += code.slice(i, e); i = e; continue; }
    if (code.startsWith("_root", i) && !/[\w$.]/.test(code[i - 1] ?? "") && !/[\w$]/.test(code[i + 5] ?? "")) {
      // An assignment, `_root = x;`: set("_root", x), a SetVariable as the
      // original compiler wrote it (eval("_root") = x doesn't compile).
      const assign = /^\s*=(?!=)/.exec(code.slice(i + 5));
      if (assign) {
        const start = i + 5 + assign[0].length;
        const end = statementEnd(code, start);
        out += `set("_root",${code.slice(start, end)})`; i = end; continue;
      }
      out += 'eval("_root")'; i += 5; continue;
    }
    out += c; i++;
  }
  return out;
}
