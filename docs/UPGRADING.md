# Moving to a newer official client

When Ankama ships a new Retro version, its `loader.swf` is obfuscated again,
with new ids. The toolkit (`tools/deob/`) recovers the names by matching the
new code against **our current sources**: unchanged code gets the same names,
so `git merge` then shows mostly what Ankama changed — and conflicts only
where our changes meet theirs.

Commands below for version `1.50.0`; `$OFFICIAL` = a **copy** of the new
official `resources/app/retroclient/loader.swf`, `$FFDEC` = your ffdec.jar.
Each step runs from the repo root; a separate worktree keeps your own branch
untouched: `git worktree add ../retro-client-upgrade upstream`.

The official loader comes from Ankama's CDN, no install needed (the same on
every platform):

```bash
node tools/official-loader.mjs 1.50.0     # → .tmp/official-1.50.0/loader.swf ($OFFICIAL)
```

**One version at a time**: when two came out (1.49.9 then 1.49.10), install
both in turn, each a commit of `upstream`, so each diff shows one version's
changes. The CDN only names the current release; Ankama's launcher keeps the
list from its last check (`zaap/repositories/repositories.json` in its data
folder: `~/.config` on Linux, `%APPDATA%` on Windows, `~/Library/Application
Support` on macOS), which `official-loader.mjs` reads for the one before. An older one needs its
release name (`6.0_1.49.9.5673.465-64394b4`).

## 0. Start from up-to-date tools

`upstream` must have the current `tools/`, `base/` and build fixes, which are
usually committed on `main`. When `main` holds no feature (features live on
their own branches until merged), bring them over first:

```bash
git switch upstream
git merge --ff-only main      # else: cherry-pick main's tooling commits
```

## 1. Deobfuscate (≈5–10 min)

```bash
node tools/deob/src/deob.ts $OFFICIAL --ref src/classes --out .tmp/deob-1.50.0 --ffdec $FFDEC
```

`deob.ts` cleans the control flow, matches names, writes `runnable.swf` and
checks it (four `ok`). Check the version the code states — it names the base,
whatever the launcher says:

```bash
grep -E 'static var (SUB|SUBSUB)?VERSION' .tmp/deob-1.50.0/scripts/scripts/__Packages/dofus/Constants.as
```

## 2. Name accessors and what's left

The obfuscator gives a member the same id from one version to the next, so
the names the previous base really applied (`base/<previous>/names/applied.json`,
`$PREV` below) name everything the new version kept — exactly as before.
Without them, the matcher's votes would move private members' names between
ids at each version (see § 4). The new registrations come after them
(`accessors.json` wins), then names by role:

```bash
PREV=base/1.49.8/names/applied.json
node tools/deob/src/accessors.ts .tmp/deob-1.50.0 --extra $PREV
node tools/deob/src/rename-only.ts .tmp/deob-1.50.0 --ref src/classes \
  --extra $PREV,.tmp/deob-1.50.0/accessors.json --ffdec $FFDEC     # decompiles with these names
node tools/deob/src/align.ts .tmp/deob-1.50.0 --ref src/classes --out .tmp/deob-1.50.0/by-role.json
node tools/deob/src/leftovers.ts .tmp/deob-1.50.0/scripts/scripts/__Packages
```

(A base without `applied.json`: leave `$PREV` out; `align.ts` then recovers
the previous names it can.) What `leftovers.ts` still lists is new code: add
names by role to `by-role.json` (`{ "_o1b1812": "_nLoadingCount" }`). Rules
(also in the `swf-deobfuscate` skill, § 5):

- **never a name already present in the code** (`grep -rw <name>` in
  `.tmp/deob-1.50.0/scripts`): the obfuscator reuses an id for different
  members across classes, so the same name on two ids would merge two members;
  `align.ts` drops those itself;
- name a **property** rather than its getter/setter: `accessors.ts --extra`
  then names its accessors.

Then, with every name:

```bash
node tools/deob/src/accessors.ts .tmp/deob-1.50.0 --extra $PREV,.tmp/deob-1.50.0/by-role.json
node tools/deob/src/rename-only.ts .tmp/deob-1.50.0 --ref src/classes \
  --extra $PREV,.tmp/deob-1.50.0/accessors.json,.tmp/deob-1.50.0/by-role.json \
  --out .tmp/deob-1.50.0/runnable.swf --runnable --ffdec $FFDEC
node tools/deob/src/check-accessors.ts .tmp/deob-1.50.0/runnable.swf
```

`rename-only` must end with four `ok`; `check-accessors` should list only
accessors whose id is made of blanks (`"\t\n"`): step 3 handles those. One
with another id belongs to a property still unnamed: name the property.

Parameters are renamed by the obfuscator in each function, so they don't
carry over by id: a function takes the parameters of the reference member of
its final name (an accessor `__set__x` those of `function set x`). Look-alike
members — setters of one line, `this._x = v` — would otherwise be paired by
chance, each named after another's parameters (1.49.9: 59 setters).

`--ref` is the previous version's sources: once step 3 has replaced `src/`
and removed `base/<previous>/`, redoing this step needs both from git —
`git archive HEAD src/classes base/1.49.8/names | tar -x -C .tmp/ref`, then
`--ref .tmp/ref/src/classes` and `PREV=.tmp/ref/base/1.49.8/names/applied.json`.

## 3. Install the base and its sources

```bash
mkdir -p .tmp/names && cp .tmp/deob-1.50.0/{accessors,by-role}.json .tmp/names/
cp .tmp/deob-1.50.0/runnable.names.json .tmp/names/applied.json     # the next upgrade's $PREV
node tools/new-base.mjs 1.50.0 .tmp/deob-1.50.0/runnable.swf --upstream $OFFICIAL --names .tmp/names
```

It replaces `src/` with the new export, makes accessors recompilable, and
**carries over the previous base's hand fixes**: wherever `src/` differed from
that base's own export (decompiler artifacts fixed by hand), the change is
merged into the new export; conflicts are listed (`<<<<<<<` markers). It sets
`retro.json` to 1.50.0 and lists what doesn't compile back. Fix those — same
meaning, compilable form.

**Character ids are kept.** Ankama's compiler numbers shapes, images,
sprites, buttons and texts in order: one added near the start shifts every id
after it (1.49.8: all of them), and with them every file of `src/assets/` and
`src/timeline/` — and an id written in a `sprite.json` would name another
graphic. So `new-base.mjs` first renumbers the runnable (`tools/ids.mjs`):
each character takes the id it had in the previous base, found by its export
name, then by where a character found shows it (a sprite's frame and depth, a
button's record, a text's font, a shape's bitmap), then by its content, then
by its place among the definitions; a new one takes an id above any used. It
prints how many it found each way (1.49.7 → 1.49.8: 3 696 kept, 1 new, 2
gone). `base/1.50.0/ids.json` lists the runnable's ids that changed (to find
a character of the official client in the base), in runs: `"252-260": 248`
is 252 → 248 … 260 → 256. The diff then shows what
Ankama changed. When Ankama's compiler re-encodes its shapes, most
come back as the same SVG (docs/ASSETS.md; 1.50.1: 149 of 183); the rest
differ by a twip here and there, or in the order of their paths: that's
theirs.

It also extracts the new base's graphics (`src/assets/`, docs/ASSETS.md) and
sprites (`sprite.json`, docs/SPRITES.md), and carries yours over: an edited
graphic when Ankama left it as it was, an edited sprite's edits merged into
theirs. What it couldn't carry over is listed (kept
in `.tmp/assets-kept/`, `.tmp/sprites-kept/`), and sprite conflicts are
marked `<<<<<<<` like code. Then:

```bash
git add -A src base/1.50.0                               # manifest.mjs counts tracked files only
node tools/manifest.mjs 1.50.0 --upstream $OFFICIAL     # build.mjs needs it
node tools/build.mjs --full                              # every file compiles
node tools/test-assets.mjs --update && node tools/test-sprites.mjs  # graphics and sprites round trip
node tools/package.mjs --run            # the base alone: must play like the official client
git add -A && git commit -m "Upstream 1.50.0"
```

`new-base.mjs` removes `base/<previous>/` (set aside in `.tmp/` while it
runs): git pairs its files with `base/1.50.0/`'s, so the commit shows the
base's renames and what changed in them — not 60 000 lines of a new folder.
For that, the base's files keep a stable order: `names/*.json` sorted by id
(`deob.ts` writes them by votes), `ids.json` in runs; the matcher's
`names.json` (votes that move at each version) stays in `.tmp/deob-<v>/`.
The previous base stays in git history (`git show HEAD~1:base/<previous>/…`).

**The deobfuscator improved** (a cleaning rule added in `tools/deob/src/clean.ts`):
the current base can take it without a new deobfuscation — cleaned again,
then installed again like a new base (its hand fixes carried over):

```bash
node tools/deob/src/reclean.ts base/1.50.0/loader.swf .tmp/reclean.swf
node tools/new-base.mjs 1.50.0 .tmp/reclean.swf --upstream $OFFICIAL
```

then the rest of this section, from `git add`. Do it on the oldest base the
next upgrade compares with: dead code left in one version and removed in the
next shows as a change.

## 4. Merge into main

```bash
git switch main
git merge upstream
```

Conflicts are places where Ankama changed code we changed too: resolve them in
`src/` as usual. Then `node tools/build.mjs`, test in game, commit.

**Names can move between versions.** Private members (`_nGuild`, `_bRadio`…)
are named by a vote across classes, and the obfuscator reuses ids: a member
may come back under another name even where Ankama changed nothing. Git
applies that rename to their lines, not to ours, so code of ours that uses
the old name breaks silently. After the merge, check that every member our
changes use still exists — for each feature's diff, the `this._x` / `.x` it
reads or writes must still be declared or assigned somewhere in the new
sources.

Diff noise to expect: such renames, and FFDec printing member declarations
(`var api;`) in another order — harmless.
