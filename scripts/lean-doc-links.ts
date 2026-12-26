/**
 * Links from a block's `lean.ref` to its declaration in the published Lean
 * render (owner, 2026-11-28: "Lean definitions should be linked in
 * definitions index").
 *
 * The site publishes one Lean sub-KG per Lake package, at the visualiser
 * route qou.json declares for that package's `lean` directory
 * (`en/lean/qou/`, `en/lean/ugb/`, `en/lean/leitner2005/`). A declaration
 * opens at `<route>/#/m/<Module>/<name>`. Its module is read from the
 * mounted Lean store (`lean/data/{index,names}.json`, qou.json
 * `lean-docs`), which the sub-KGs are cut from.
 *
 * The package to link into is the one that holds the declaration's module,
 * found by the module's root (each package's lakefile lists its roots). The
 * ref's own package is tried first, then every other declared render, as the
 * platform's block panel does (folio-assistant-core#889). A ref that names
 * neither a declaration nor a module of the sources, or whose module no
 * package holds, resolves to nothing, and {@link LeanLinker.unresolved}
 * records it.
 */
import { existsSync, readFileSync } from "node:fs";
import { join } from "node:path";
import { spawnSync } from "node:child_process";

interface Render { pkg: string; route: string; roots: Set<string> }

export interface LeanLinker {
  /** The rendered page of `ref` (`pkg:Decl.Name`), or undefined. */
  url(ref: string): string | undefined;
  /** Every ref asked for that did not resolve. */
  unresolved: Set<string>;
  /** Refs that resolved from the sources but are not in the mounted Lean store; undefined when no store is mounted. */
  notRendered: Set<string> | undefined;
}

/** Module roots of one Lake package: each lean_lib name and the first segment of its globs and roots. */
function lakeRoots(lakefile: string): Set<string> {
  const roots = new Set<string>();
  const text = readFileSync(lakefile, "utf8");
  for (const block of text.split(/^\[\[lean_lib\]\]/m).slice(1)) {
    const body = block.split(/^\[/m)[0]!;
    const name = /^\s*name\s*=\s*"([^"]+)"/m.exec(body)?.[1];
    if (name) roots.add(name);
    for (const key of ["globs", "roots"]) {
      const arr = new RegExp(`^\\s*${key}\\s*=\\s*\\[([^\\]]*)\\]`, "m").exec(body)?.[1];
      for (const m of arr?.matchAll(/"([^"]+)"/g) ?? []) roots.add(m[1]!.split(".")[0]!.replace(/\+$/, ""));
    }
  }
  return roots;
}

export function leanLinker(repoRoot: string): LeanLinker {
  const decl = JSON.parse(readFileSync(join(repoRoot, "qou.json"), "utf8"));
  const site = String(decl.canonicalUrl ?? "").replace(/\/$/, "");
  const run = spawnSync("python3", ["-I", join(repoRoot, "scripts", "lean-decl-modules.py")], { cwd: repoRoot, encoding: "utf8", maxBuffer: 1 << 28 });
  if (run.status !== 0) throw new Error(`lean-decl-modules.py failed: ${run.stderr}`);
  const src: { decls: Record<string, string>; modules: string[] } = JSON.parse(run.stdout);
  const sourceModules = new Set(src.modules);
  const store = join(repoRoot, "lean", "data");
  let rendered: Set<string> | undefined;
  if (existsSync(join(store, "index.json")) && existsSync(join(store, "names.json"))) {
    const modules: { name: string }[] = JSON.parse(readFileSync(join(store, "index.json"), "utf8")).modules;
    rendered = new Set(modules.map((m) => m.name));
    for (const row of JSON.parse(readFileSync(join(store, "names.json"), "utf8")) as [string][]) rendered.add(row[0]);
  }

  const renders: Render[] = [];
  for (const d of decl.directories ?? []) {
    if (!(d.graphTypologies ?? []).includes("lean")) continue;
    const ref = d.coverage?.visualiser?.[0]?.ref as string | undefined;
    const m = ref && /^(en\/lean\/([^/]+))\/index\.html$/.exec(ref);
    const lakefile = d.path && join(repoRoot, d.path, "lakefile.toml");
    if (!m || !lakefile || !existsSync(lakefile)) continue;
    renders.push({ pkg: m[2]!, route: m[1]!, roots: lakeRoots(lakefile) });
  }

  const unresolved = new Set<string>();
  const notRendered = rendered ? new Set<string>() : undefined;
  return {
    unresolved,
    notRendered,
    url(ref) {
      const pkg = /^([a-z0-9]+):/.exec(ref)?.[1];
      const name = ref.replace(/^[a-z0-9]+:/, "");
      const isModule = sourceModules.has(name);
      const mod = isModule ? name : src.decls[name];
      const root = mod?.split(".")[0];
      const order = [...renders.filter((r) => r.pkg === pkg), ...renders.filter((r) => r.pkg !== pkg)];
      const hit = root === undefined ? undefined : order.find((r) => r.roots.has(root));
      if (!hit) {
        unresolved.add(ref);
        return undefined;
      }
      if (rendered && !rendered.has(name)) notRendered!.add(ref);
      // A declaration name that needs percent-encoding (a subscript such as `e₁`) links to its
      // module page instead: the paper renders the URL inside \href, where `%` starts a LaTeX
      // comment and swallows the rest of the line.
      const enc = encodeURIComponent(name);
      return `${site}/${hit.route}/#/m/${mod}${isModule || enc.includes("%") ? "" : `/${enc}`}`;
    },
  };
}

/** The Lean table cell for `ref`: the name as a link to its rendered page, or plain code when it does not resolve. */
export function leanCell(linker: LeanLinker, ref?: string): string {
  if (!ref) return "—";
  const name = ref.replace(/^[a-z0-9]+:/, "");
  const url = linker.url(ref);
  return url ? `[\`${name}\`](${url})` : `\`${name}\``;
}
