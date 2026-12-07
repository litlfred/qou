#!/usr/bin/env bun
/**
 * simulators-index.ts — the machine-readable list of every simulator, for
 * anyone building on them (simulators/README.md is the prose).
 *
 *   bun scripts/simulators-index.ts            # write simulators/index.json
 *   bun scripts/simulators-index.ts --check    # exit 1 if index.json is stale
 *   bun scripts/simulators-index.ts --strict   # also exit 1 on any finding
 *
 * Sources, nothing kept by hand:
 *   - the sim: blocks under folio/ (label, title, html, uses, views): the KG
 *     facts that name each simulator and its views;
 *   - each page under simulators/, read as text: whether it speaks the
 *     QouSim contract (simulators/lib/qou-sim.js), the ref and figure it
 *     registers, the engine it loads (the qou-mesh wasm, or JavaScript in the
 *     page), the repository files it fetches, and the `mirrors` it declares
 *     (the Rust or Python code that computes the same values), and whether
 *     it declares measured inputs (empiricalInputs).
 *
 * Findings (a page with no sim: block, a sim: block whose page is missing, a
 * page that does not register, a registered ref that is not its block's label,
 * a mirror path that does not exist) are listed in index.json and printed.
 * They are warnings unless --strict.
 */
import { readFileSync, writeFileSync, existsSync, readdirSync, statSync } from "node:fs";
import { join, relative, resolve } from "node:path";

const ROOT = resolve(import.meta.dir, "..");
const OUT = join(ROOT, "simulators/index.json");
const args = new Set(process.argv.slice(2));

function walk(dir: string, out: string[] = []): string[] {
  for (const n of readdirSync(dir)) {
    if (n === "node_modules" || n === "lean" || n.startsWith(".")) continue;
    const p = join(dir, n);
    if (statSync(p).isDirectory()) walk(p, out);
    else if (n.endsWith(".ts")) out.push(p);
  }
  return out;
}

type View = { name: string; title?: string; params: Record<string, unknown> };
const blocks: any[] = [];
const findings: string[] = [];
for (const f of walk(join(ROOT, "folio"))) {
  if (f.includes("/schema/") || f.includes("/pipeline/")) continue;
  const src = readFileSync(f, "utf8");
  if (!/\bsimulator\(\{/.test(src)) continue;
  try {
    const m = await import(f);
    if (m.default && m.default.kind === "simulator") blocks.push({ ...m.default, _file: relative(ROOT, f) });
  } catch (e) {
    findings.push(`${relative(ROOT, f)}: could not load (${(e as Error).message})`);
  }
}

/** A string or string-array value from the first QouSim.register({...}) in a page. */
function registerField(reg: string, key: string): string | string[] | null {
  const s = reg.match(new RegExp(`\\b${key}\\s*:\\s*(["'\`])([^"'\`]*)\\1`));
  if (s) return s[2];
  const a = reg.match(new RegExp(`\\b${key}\\s*:\\s*\\[([^\\]]*)\\]`));
  if (a) return [...a[1].matchAll(/(["'`])([^"'`]*)\1/g)].map((x) => x[2]);
  return null;
}

function scanPage(path: string) {
  const html = readFileSync(join(ROOT, path), "utf8");
  const at = html.indexOf("QouSim.register(");
  const reg = at < 0 ? "" : html.slice(at, at + 2000);
  const loadsContract = /src=["'](?:\.\/)?lib\/qou-sim\.js["']/.test(html);
  const wasm = /pkg-mesh\/qou_mesh_wasm\.js|lib\/qou-mesh\.mjs/.test(html);
  const fetches = [...new Set([...html.matchAll(/["'`](?:\.\.\/)*((?:computations|library|figures|data)\/[\w./-]+\.json)["'`]/g)].map((m) => m[1]))].sort();
  const mirrors = (registerField(reg, "mirrors") as string[] | null) || [];
  const emp = reg.match(/\bempiricalInputs\s*:\s*(true|false)/);
  return {
    contract: loadsContract && at >= 0,
    registers: at >= 0 ? (registerField(reg, "ref") as string | null) : null,
    figure: at >= 0 ? (registerField(reg, "figure") as string | null) : null,
    capture: at >= 0 ? (registerField(reg, "capture") as string | null) : null,
    empiricalInputs: emp ? emp[1] === "true" : null,
    engine: wasm ? "qou-mesh (wasm, crates/qou-mesh)" : "JavaScript in the page",
    fetches,
    mirrors,
  };
}

const pages = readdirSync(join(ROOT, "simulators")).filter((n) => n.endsWith(".html")).sort().map((n) => `simulators/${n}`);
const byHtml = new Map<string, any[]>();
for (const b of blocks) {
  const h = String(b.html).replace(/^\.?\//, "");
  if (!byHtml.has(h)) byHtml.set(h, []);
  byHtml.get(h)!.push(b);
}

const sims: any[] = [];
for (const b of [...blocks].sort((x, y) => x.label.localeCompare(y.label))) {
  const html = String(b.html).replace(/^\.?\//, "");
  const exists = existsSync(join(ROOT, html));
  const views: View[] = [b.defaultView, ...(b.views || [])].filter(Boolean).map((v: View) => ({ name: v.name, title: v.title, params: v.params || {} }));
  const page = exists ? scanPage(html) : null;
  if (!exists) findings.push(`${b.label}: page ${html} does not exist (${b._file})`);
  else if (!page!.contract) findings.push(`${b.label}: ${html} does not speak the QouSim contract (no QouSim.register / lib/qou-sim.js)`);
  else if (page!.registers && byHtml.get(html)!.length === 1 && page!.registers !== b.label)
    findings.push(`${b.label}: ${html} registers as ${page!.registers}`);
  for (const m of page?.mirrors || []) if (!existsSync(join(ROOT, m))) findings.push(`${b.label}: mirror ${m} does not exist`);
  sims.push({
    ref: b.label,
    title: b.title,
    page: html,
    block: b._file,
    uses: b.uses || [],
    views,
    url: exists ? `${html}?${new URLSearchParams(Object.entries(views[0]?.params || {}).map(([k, v]) => [k, String(v)]))}` : null,
    ...(page ? { contract: page.contract, figure: page.figure, capture: page.capture, empiricalInputs: page.empiricalInputs, engine: page.engine, fetches: page.fetches, mirrors: page.mirrors } : { contract: false }),
  });
}
const orphans = pages.filter((p) => !byHtml.has(p)).map((p) => ({ page: p, ...scanPage(p) }));
for (const o of orphans) findings.push(`${o.page}: no sim: block names this page`);

const index = {
  $schema: "qou-simulators-index/v1",
  generatedBy: "bun scripts/simulators-index.ts (do not edit by hand)",
  contract: "simulators/lib/qou-sim.js",
  docs: "simulators/README.md",
  simulators: sims,
  pagesWithoutBlock: orphans,
  findings: findings.sort(),
};
const text = JSON.stringify(index, null, 2) + "\n";

if (args.has("--check")) {
  const cur = existsSync(OUT) ? readFileSync(OUT, "utf8") : "";
  if (cur !== text) {
    console.error("simulators/index.json is stale: run `bun scripts/simulators-index.ts`");
    process.exit(1);
  }
} else {
  writeFileSync(OUT, text);
}
const speaking = sims.filter((s) => s.contract).length;
console.log(`simulators: ${sims.length} sim: blocks, ${speaking} speak the QouSim contract, ${orphans.length} page(s) without a block`);
for (const f of index.findings) console.log(`  finding: ${f}`);
if (args.has("--strict") && index.findings.length) process.exit(1);
