#!/usr/bin/env bun
/**
 * lean-docs-refresh — re-render the compiled Lean pages into the Lean store
 * (`lean/`, branch cat/folio-assistant-sci/lean-docs), part by part.
 *
 * Owner, 2027-01-01: "Re-render now, then keep it fresh". The library is too
 * large to compile in one job, so each run compiles what it can, cheapest
 * first, renders every module whose compiled file is current, and keeps the
 * earlier pages of the rest (`lean-kg-publish --carry`). The compiled files go
 * back to the Lake cache, so the next run starts further on.
 *
 *   plan    --workspace <dir> --out <dir>
 *           writes <out>/build.txt, one Lake target per line: the modules that
 *           hold a declaration some content block names, then the modules the
 *           store already shows, each group ordered so that the targets needing
 *           the fewest uncompiled modules come first
 *   render  --workspace <dir> --out <dir> --doc-gen4 <binary> --ref <sha>
 *           [--jobs N] [--lake-log <file>]...
 *           renders the planned modules that are current into <out>/site/lean
 *
 *   push    --out <dir> [--dry-run]
 *           commits <out>/site/lean on the store branch's tip, with the source
 *           commit and the counts in its manifest, and pushes it. --dry-run
 *           makes the commit and does not push it
 *
 * `--workspace` is the directory `lake` runs in; its packages must be under
 * `.lake/packages`. The root workspace knows every paper's library.
 *
 * "Current" is Lake's answer, not this script's: `lake build --no-build -v`
 * lists every module whose compiled file matches its source, so a compiled file
 * left behind by an older source is never rendered as today's.
 *
 * @module scripts/lean-docs-refresh
 */
import { Database } from "bun:sqlite";
import { cpSync, existsSync, mkdirSync, readdirSync, readFileSync, realpathSync, rmSync, writeFileSync } from "node:fs";
import { cpus } from "node:os";
import { dirname, join, relative, resolve } from "node:path";

const ROOT = resolve(import.meta.dir, "..");
const QOU = "folio/quantum-observable-universe/lean";

export interface Package {
  /** Directory holding the module tree, absolute. */
  dir: string;
  /** Blob URL prefix of `dir`, without a trailing slash. */
  url: string;
}

/** The modules a Lean source imports. */
export function importsOf(src: string): string[] {
  return [...src.matchAll(/^[ \t]*(?:public[ \t]+)?(?:meta[ \t]+)?import[ \t]+(?:all[ \t]+)?([\w.«»']+)/gm)].map((m) => m[1]!);
}

/** Whether a Lean source declares anything, rather than only importing. */
export const declaresSomething = (src: string) =>
  /^[ \t]*(?:@\[[^\]]*\][ \t]*)*(?:(?:private|protected|noncomputable|unsafe|partial|nonrec|public)[ \t]+)*(?:theorem|lemma|def|abbrev|structure|class|instance|inductive|axiom|opaque|alias|irreducible_def)\b/m.test(src);

/**
 * `modules` still in the source, with each one that now only imports replaced
 * by the modules it imports: a result that moved to another library keeps a
 * page, under its new module. Pass only modules that used to declare something:
 * a file that always only imported (a library's root) is an index, not a shim.
 */
export function withShimsFollowed(modules: readonly string[], text: (m: string) => string | undefined): string[] {
  const out = new Set<string>(), seen = new Set<string>(), stack = [...modules];
  while (stack.length) {
    const m = stack.pop()!;
    if (seen.has(m)) continue;
    seen.add(m);
    const src = text(m);
    if (src === undefined) continue;
    if (declaresSomething(src)) out.add(m); else stack.push(...importsOf(src));
  }
  return [...out].sort();
}

/**
 * `targets` in an order that compiles as many as possible early: each time the
 * one needing the fewest modules that are neither compiled nor already queued.
 * `imports` gives a module's local imports, undefined for a module outside the
 * workspace.
 */
export function cheapestFirst(targets: readonly string[], imports: (m: string) => readonly string[] | undefined, compiled: ReadonlySet<string>): string[] {
  const needs = new Map<string, Set<string>>();
  for (const t of targets) {
    const need = new Set<string>(), seen = new Set<string>(), stack = [t];
    while (stack.length) {
      const m = stack.pop()!;
      if (seen.has(m)) continue;
      seen.add(m);
      const i = imports(m);
      if (i === undefined) continue;
      if (!compiled.has(m)) need.add(m);
      stack.push(...i);
    }
    needs.set(t, need);
  }
  // Queueing a module lowers the cost of every target that needs it, so keep the targets by cost.
  const neededBy = new Map<string, string[]>(), cost = new Map<string, number>(), at: Set<string>[] = [];
  const put = (t: string, c: number) => { cost.set(t, c); (at[c] ??= new Set()).add(t); };
  for (const [t, need] of needs) {
    put(t, need.size);
    for (const m of need) { const l = neededBy.get(m); if (l) l.push(t); else neededBy.set(m, [t]); }
  }
  const out: string[] = [];
  for (let c = 0; c < at.length; c++) {
    while (at[c]?.size) {
      const t = at[c]!.values().next().value!;
      at[c]!.delete(t);
      cost.delete(t);
      out.push(t);
      let lowest = c;
      for (const m of needs.get(t)!) {
        for (const o of neededBy.get(m) ?? []) {
          const now = cost.get(o);
          if (now === undefined) continue;
          at[now]!.delete(o);
          put(o, now - 1);
          lowest = Math.min(lowest, now - 1);
        }
        neededBy.delete(m);
      }
      if (lowest < c) c = lowest;
    }
  }
  return out;
}

/**
 * The modules `lake build --no-build -v` reports as current. Those are the ones
 * it replays: "Ran" is a module it visited and could not use, because something
 * it imports is out of date.
 */
export function currentModules(log: string): Set<string> {
  return new Set([...log.matchAll(/^[✔⚠ℹ] \[\d+\/\d+\] (?:Replayed|Built) ([\w.'«»]+)(?: \(|$)/gm)].map((m) => m[1]!));
}

const run = (cmd: string[], opts: { cwd?: string; env?: Record<string, string | undefined> } = {}) => {
  const r = Bun.spawnSync(cmd, { cwd: opts.cwd ?? ROOT, env: { ...process.env, ...opts.env }, stdout: "pipe", stderr: "pipe" });
  return { code: r.exitCode, out: r.stdout.toString(), err: r.stderr.toString() };
};
const must = (cmd: string[], opts: { cwd?: string; env?: Record<string, string | undefined> } = {}) => {
  const r = run(cmd, opts);
  if (r.code !== 0) throw new Error(`${cmd.slice(0, 4).join(" ")} exited ${r.code}: ${(r.err || r.out).slice(-2000)}`);
  return r.out;
};

interface World {
  packages: Package[];
  /** Block sibling modules (QOUBlocks, ...) and their real source, repository-relative. */
  shadow: Map<string, string>;
  ref: string;
}

const REPO = process.env.GITHUB_REPOSITORY ?? "litlfred/qou";

function world(workspace: string, ref: string): World {
  const packages: Package[] = [QOU, "folio/unital-groebner-bases/lean", "folio/leitner2005-formal-groups/lean", "folio/fothleitner2003-quaternionic-flags/lean"]
    .map((d) => ({ dir: join(ROOT, d), url: `https://github.com/${REPO}/blob/${ref}/${d}` }));
  // Libraries this owner keeps in another repository (mathlibContrib), at the revision the manifest pins.
  const manifest = JSON.parse(readFileSync(join(workspace, "lake-manifest.json"), "utf8")) as { packages: { type: string; name: string; url?: string; rev?: string; subDir?: string | null }[] };
  const owner = REPO.split("/")[0]!.toLowerCase();
  for (const p of manifest.packages) {
    const gh = /^https:\/\/github\.com\/([^/]+)\/([^/]+?)(?:\.git)?$/.exec(p.url ?? "");
    if (p.type !== "git" || !gh || gh[1]!.toLowerCase() !== owner || !p.subDir) continue;
    const dir = join(workspace, ".lake/packages", p.name, p.subDir);
    if (existsSync(dir)) packages.push({ dir, url: `https://github.com/${gh[1]}/${gh[2]}/blob/${p.rev}/${p.subDir}` });
  }
  const shadow = new Map<string, string>();
  for (const l of must(["python3", "scripts/gen-lean-blocks-shadow.py", "--list"]).split("\n")) {
    const [, mod, src] = l.split("\t");
    if (mod && src) shadow.set(mod, src);
  }
  return { packages, shadow, ref };
}

/** A module's source file and the GitHub page of it, when the workspace holds it. */
function sourceOf(w: World, mod: string): { file: string; url: string } | undefined {
  const s = w.shadow.get(mod);
  if (s !== undefined) return { file: join(ROOT, s), url: `https://github.com/${REPO}/blob/${w.ref}/${s}` };
  const rel = `${mod.replaceAll(".", "/")}.lean`;
  for (const p of w.packages) if (existsSync(join(p.dir, rel))) return { file: join(p.dir, rel), url: `${p.url}/${rel}` };
  return undefined;
}

/** Every module with a compiled file somewhere in the workspace; whether it is current is Lake's to say. */
function compiledModules(w: World): Set<string> {
  const out = new Set<string>();
  for (const p of w.packages) {
    const lib = join(p.dir, ".lake/build/lib/lean");
    if (existsSync(lib)) for (const f of new Bun.Glob("**/*.olean").scanSync(lib)) out.add(f.slice(0, -6).replaceAll("/", "."));
  }
  return out;
}

const storeIndex = () => {
  const f = join(ROOT, "lean/data/index.json");
  if (!existsSync(f)) throw new Error("the Lean store is not mounted at lean/: bun run cat state:mount");
  return (JSON.parse(readFileSync(f, "utf8")) as { modules: { name: string; decls: number }[] }).modules;
};

/** The layer directory: mounted in the checkout, or the light mount CI makes. */
function layer(name: string): string {
  const plat = process.env.QOU_PLATFORM ?? ROOT;
  const d = join(plat, name);
  if (!existsSync(d)) throw new Error(`${d} is not there: mount the platform, or set QOU_PLATFORM`);
  return d;
}

/** The modules holding a declaration that some content block names in `lean.ref`. */
async function paperModules(w: World): Promise<{ modules: Set<string>; missing: string[] }> {
  const { leanDeclIndex } = (await import(join(layer("folio-assistant-core"), "scripts/lean-decl-index.ts"))) as { leanDeclIndex(root: string): Map<string, { file: string }> };
  const wanted = new Set<string>();
  for (const f of new Bun.Glob("folio/*/**/*.ts").scanSync(ROOT)) {
    if (/\/(lean|node_modules)\//.test(f)) continue;
    const m = /lean:\s*\{[^}]*?ref:\s*(["'])(.*?)\1/s.exec(readFileSync(join(ROOT, f), "utf8"));
    if (m) wanted.add(m[2]!.replace(/^[a-z][a-z0-9-]*:/, ""));
  }
  const byFile = new Map<string, string>();
  for (const [mod, src] of w.shadow) byFile.set(realpathSync(join(ROOT, src)), mod);
  const indexes = [...w.packages.map((p) => ({ dir: p.dir, index: leanDeclIndex(p.dir) })), { dir: undefined, index: leanDeclIndex(join(ROOT, "folio")) }];
  const modules = new Set<string>(), missing: string[] = [];
  for (const d of wanted) {
    if (sourceOf(w, d) !== undefined) { modules.add(d); continue; } // a `lean.ref` may name a whole module
    let found = false;
    for (const { dir, index } of indexes) {
      const hit = index.get(d);
      if (!hit) continue;
      const mod = byFile.get(realpathSync(hit.file)) ?? (dir === undefined ? undefined : relative(dir, hit.file).replace(/\.lean$/, "").replaceAll("/", "."));
      if (mod === undefined || sourceOf(w, mod) === undefined) continue;
      modules.add(mod);
      found = true;
      break;
    }
    if (!found) missing.push(d);
  }
  return { modules, missing };
}

async function plan(workspace: string, out: string): Promise<void> {
  must(["python3", "scripts/gen-lean-blocks-shadow.py", "--write"]);
  const w = world(workspace, "HEAD");
  const { modules: paper, missing } = await paperModules(w);
  const text = (m: string) => { const s = sourceOf(w, m); return s && readFileSync(s.file, "utf8"); };
  const shown = withShimsFollowed(storeIndex().filter((m) => m.decls > 0).map((m) => m.name), text).filter((m) => !paper.has(m));
  const cache = new Map<string, string[] | undefined>();
  const imports = (m: string) => {
    if (!cache.has(m)) { const s = /^(Mathlib|Init|Std|Lean|Batteries)(\.|$)/.test(m) ? undefined : sourceOf(w, m); cache.set(m, s && importsOf(readFileSync(s.file, "utf8"))); }
    return cache.get(m);
  };
  const compiled = compiledModules(w);
  const order = [...cheapestFirst([...paper], imports, compiled), ...cheapestFirst(shown, imports, compiled)];
  mkdirSync(out, { recursive: true });
  writeFileSync(join(out, "build.txt"), order.join("\n") + "\n");
  console.log(`lean-docs-refresh: ${paper.size} module(s) hold a declaration the paper names, ${shown.length} more are in the store; ${missing.length} name(s) not found in the source${missing.length ? `: ${missing.slice(0, 20).join(", ")}` : ""}`);
}

/** Stands for every rendered module in doc-gen4's database; no such Lean module exists. */
const ALL_RENDERED = "LeanDocsRefreshRendered";

async function render(workspace: string, out: string, docGen4: string, ref: string, jobs: number, lakeLogs: string[]): Promise<void> {
  const w = world(workspace, ref);
  const planned = readFileSync(join(out, "build.txt"), "utf8").split("\n").filter(Boolean);
  // Lake exits non-zero when any target is out of date; the log is the answer.
  const check = run(["lake", "build", "--no-build", "-v", ...planned], { cwd: workspace });
  const current = currentModules(check.out + check.err);
  const todo = planned.filter((m) => current.has(m));
  if (!todo.length) throw new Error(`no planned module is current; lake said: ${(check.err || check.out).slice(-1500)}`);
  console.log(`lean-docs-refresh: rendering ${todo.length} of ${planned.length} planned module(s); the rest are not compiled from today's source`);

  const build = join(out, "docgen");
  rmSync(build, { recursive: true, force: true });
  mkdirSync(build, { recursive: true });
  const leanPath = must(["lake", "env", "printenv", "LEAN_PATH"], { cwd: workspace }).trim();
  const sysroot = must(["lake", "env", "lean", "--print-prefix"], { cwd: workspace }).trim();
  const env = { LEAN_PATH: leanPath, LEAN_SYSROOT: sysroot };
  const failed: string[] = [], dbFile = join(build, "api.db");
  const single = async (m: string) => {
    const p = Bun.spawn([docGen4, "single", "-b", build, m, dbFile, sourceOf(w, m)!.url], { cwd: workspace, env: { ...process.env, ...env }, stdout: "ignore", stderr: "pipe" });
    const err = await new Response(p.stderr).text();
    if ((await p.exited) !== 0) { failed.push(m); console.error(`::warning::doc-gen4 failed on ${m}: ${err.trim().slice(-300)}`); }
  };
  const queue = [...todo];
  await single(queue.shift()!); // the first one creates the database
  let done = 1;
  await Promise.all(Array.from({ length: jobs }, async () => {
    for (let m = queue.shift(); m !== undefined; m = queue.shift()) { await single(m); if (++done % 250 === 0) console.log(`  ${done}/${todo.length}`); }
  }));
  const rendered = todo.filter((m) => !failed.includes(m));

  const names = join(out, "external-names.tsv");
  must([join(sysroot, "bin/lean"), join(ROOT, "scripts/lean-docs-names.lean")], { cwd: workspace, env: { ...env, LEAN_DOCS_NAMES: names } });
  const db = new Database(dbFile);
  const own = new Set((db.query("select distinct module_name as m from name_info").all() as { m: string }[]).map((r) => r.m));
  const addModule = db.query("insert or ignore into modules(name) values (?)"), addName = db.query("insert or ignore into internal_names values (?, ?, 0)");
  db.exec("pragma foreign_keys = off");
  db.transaction(() => {
    const seen = new Set<string>();
    for (const l of readFileSync(names, "utf8").split("\n")) {
      const [m, n] = l.split("\t");
      if (!m || !n || own.has(m)) continue;
      if (!seen.has(m)) { seen.add(m); addModule.run(m); }
      addName.run(n, m);
    }
  })();
  // doc-gen4 puts every module it is given into one compound SELECT, which SQLite caps at 500 terms:
  // give it one module that imports them all. Its own page is dropped below with the unrendered ones.
  addModule.run(ALL_RENDERED);
  const addImport = db.query("insert or ignore into module_imports(importer, imported) values (?, ?)");
  db.transaction(() => { for (const m of rendered) addImport.run(ALL_RENDERED, m); })();
  db.close();

  must([docGen4, "bibPrepass", "-b", build, "-n"], { cwd: workspace, env });
  must([docGen4, "fromDb", "-b", build, dbFile, ALL_RENDERED], { cwd: workspace, env });
  // fromDb also writes an empty page for each imported module that was not rendered.
  const data = join(build, "doc-data"), keep = new Set(rendered);
  for (const f of readdirSync(data)) {
    const m = /^declaration-data-(.+)\.bmp$/.exec(f);
    if (m && !keep.has(m[1]!)) rmSync(join(data, f));
  }

  const shown = storeIndex().map((m) => m.name);
  // An import shim left where a module used to be declares nothing: its earlier page would show what has moved.
  const still = shown.filter((m) => { const s = sourceOf(w, m); return s !== undefined && declaresSomething(readFileSync(s.file, "utf8")); });
  writeFileSync(join(out, "still-in-source.txt"), still.join("\n") + "\n");
  const earlier = join(out, "earlier");
  rmSync(earlier, { recursive: true, force: true });
  cpSync(join(ROOT, "lean"), earlier, { recursive: true });
  const roots = [...new Set([...rendered, ...still].map((m) => m.split(".")[0]!))];
  const pub = must(["bun", "run", join(layer("folio-assistant-sci"), "adapters/paper/lean/lean-kg-publish.ts"),
    "--doc-data", data, "--site", join(out, "site"), "--route", "lean", "--modules", roots.join(","),
    "--content-root", "folio", "--repo", REPO, "--ref", ref, "--content-prefix", "folio/",
    "--carry", earlier, "--carry-only", join(out, "still-in-source.txt"),
    ...lakeLogs.flatMap((l) => ["--lake-log", l]), "--no-rail"]);
  console.log(pub.trim());
  if (!/^ {2}carried \d+ module/m.test(pub)) throw new Error("this lean-kg-publish has no --carry, so the render holds only the new modules: re-pin folio-assistant-sci (its PR 399)");
  const index = JSON.parse(readFileSync(join(out, "site/lean/data/index.json"), "utf8")) as { modules: unknown[]; totals: { decls: number; formalized: number } };
  const mathlib = (JSON.parse(readFileSync(join(workspace, "lake-manifest.json"), "utf8")) as { packages: { name: string; rev?: string }[] }).packages.find((p) => p.name === "mathlib")?.rev;
  const report: Report = {
    source: { qouSha: ref, docgen4: must(["git", "-C", dirname(docGen4), "rev-parse", "HEAD"]).trim(), toolchain: readFileSync(join(ROOT, "lean-toolchain"), "utf8").trim(), ...(mathlib ? { mathlib } : {}), method: "scripts/lean-docs-refresh.ts: doc-gen4 per module, for the modules Lake reports compiled from this commit; earlier pages kept for the others", builtAt: new Date().toISOString() },
    modules: index.modules.length, declarations: index.totals.decls, formalizing: index.totals.formalized,
    planned: planned.length, rendered: rendered.length, notCompiled: planned.length - todo.length, docGenFailed: failed,
  };
  writeFileSync(join(out, "report.json"), JSON.stringify(report, null, 1));
  console.log(`lean-docs-refresh: ${rendered.length} module(s) rendered from ${ref.slice(0, 12)}, ${failed.length} failed in doc-gen4`);
}

interface Report {
  source: Record<string, string>;
  modules: number;
  declarations: number;
  formalizing: number;
  planned: number;
  rendered: number;
  /** Planned modules with no compiled file for this commit: their page, if any, is an earlier one. */
  notCompiled: number;
  docGenFailed: string[];
}

async function push(out: string, dryRun: boolean): Promise<number> {
  const site = join(out, "site/lean");
  const report = JSON.parse(readFileSync(join(out, "report.json"), "utf8")) as Report;
  const before = storeIndex().length;
  console.log(`lean-docs-refresh: the store goes from ${before} to ${report.modules} module(s)`);
  // A render that lost most of the store is a fault here, not a result.
  if (report.modules < before * 0.8) { console.error("refusing to push: more than a fifth of the modules would go"); return 1; }
  const message = `lean-docs: ${report.rendered} module(s) rendered from ${report.source.qouSha!.slice(0, 12)}, ${report.modules} in all`;
  const branch = (JSON.parse(readFileSync(join(ROOT, "qou.json"), "utf8")) as { directories: { id: string; source?: { branch: string } }[] }).directories.find((d) => d.id === "lean-docs")!.source!.branch;

  // One commit on the branch's tip, made with an index of its own. The platform's branch-store
  // splices file by file, and this store has about ten thousand files in one directory:
  // measured 2027-01-01, it had pushed nothing after nine minutes.
  const stage = join(out, "stage");
  rmSync(stage, { recursive: true, force: true });
  mkdirSync(stage, { recursive: true });
  // The store keeps the data and the viewer; the site step writes the per-module (m/), per-declaration
  // (d/) and UML pages again from them, for each package.
  const pages = new Set(["m", "d", "uml"].map((p) => join(site, p)));
  cpSync(site, join(stage, "lean"), { recursive: true, filter: (p) => !pages.has(p) });
  const who = { NAME: "lean-docs-refresh", EMAIL: "noreply@github.com" };
  const env = { GIT_INDEX_FILE: join(out, "store.index"), GIT_AUTHOR_NAME: who.NAME, GIT_AUTHOR_EMAIL: who.EMAIL, GIT_COMMITTER_NAME: who.NAME, GIT_COMMITTER_EMAIL: who.EMAIL };
  const git = (...args: string[]) => must(["git", ...args], { env }).trim();
  git("fetch", "-q", "--no-tags", "--depth=1", "origin", `refs/heads/${branch}`);
  const tip = git("rev-parse", "FETCH_HEAD");
  const m = JSON.parse(git("show", `${tip}:manifest.json`)) as Record<string, unknown>;
  if (m.$schema !== "state-manifest/v1" || m.keyedBy !== "tip") { console.error(`refusing to push: ${branch} is not a tip-keyed state branch`); return 1; }
  m.source = report.source;
  m.graphs = [{ path: "lean", kind: "folio-lean-kg/v1", publisher: "scripts/lean-docs-refresh.ts", modules: report.modules, declarations: report.declarations, formalizing: report.formalizing }];
  m.coverage = { planned: report.planned, rendered: report.rendered, notCompiled: report.notCompiled, docGenFailed: report.docGenFailed, declarationUrl: "lean/#/m/<Module>/<declName>" };
  writeFileSync(join(stage, "manifest.json"), JSON.stringify(m, null, 1) + "\n");
  git("read-tree", tip);
  git("rm", "-r", "-q", "-f", "--cached", "lean");
  git(`--git-dir=${git("rev-parse", "--absolute-git-dir")}`, `--work-tree=${stage}`, "-C", stage, "add", "-f", "lean", "manifest.json");
  const commit = git("commit-tree", git("write-tree", "--missing-ok"), "-p", tip, "-m", message);
  if (dryRun) { console.log(`lean-docs-refresh: would push ${commit}`); return 0; }
  // No force: a writer that got there first makes this fail, and the next run starts from its tip.
  git("-c", "pack.useSparse=false", "push", "-q", "origin", `${commit}:refs/heads/${branch}`);
  console.log(`lean-docs-refresh: ${branch} is at ${commit.slice(0, 12)}: ${message}`);
  return 0;
}

if (import.meta.main) {
  const argv = process.argv.slice(2);
  const at = (f: string) => { const i = argv.indexOf(f); return i >= 0 ? argv[i + 1] : undefined; };
  const workspace = at("--workspace"), out = at("--out");
  if (argv[0] === "push" && out) process.exit(await push(resolve(out), argv.includes("--dry-run")));
  const gen = at("--doc-gen4"), ref = at("--ref");
  if (!workspace || !out || !["plan", "render"].includes(argv[0] ?? "") || (argv[0] === "render" && (!gen || !ref))) {
    console.error("usage: lean-docs-refresh.ts plan --workspace <dir> --out <dir> | render --workspace <dir> --out <dir> --doc-gen4 <binary> --ref <sha> [--jobs N] [--lake-log <file>]... | push --out <dir> [--dry-run]");
    process.exit(2);
  }
  if (argv[0] === "plan") await plan(resolve(workspace), resolve(out));
  else await render(resolve(workspace), resolve(out), resolve(gen!), ref!, Number(at("--jobs") ?? cpus().length), argv.flatMap((a, i) => (a === "--lake-log" && argv[i + 1] ? [resolve(argv[i + 1]!)] : [])));
}
