#!/usr/bin/env bun
/**
 * check-figure-provenance.ts — check every figure provenance record and every
 * block that cites one.
 *
 *   bun scripts/check-figure-provenance.ts          # exit 1 on any error
 *
 * Records: figures/*.provenance.json (qou-figure-provenance/v1, typology
 * typologies/figure-provenance.json). For each record:
 *   - the fields pass QouFigureProvenance.validate (simulators/lib/figure-provenance.js);
 *   - the output file exists and its sha256 is the recorded one;
 *   - every file in generator.files still hashes the same (otherwise the
 *     simulator or a library it loaded changed: regenerate the figure);
 *   - generator.uncommittedChanges is empty (a figure made from uncommitted
 *     code names a commit that did not draw it);
 *   - a simulator generator names an existing sim: block whose html is
 *     generator.path, and a named view exists with exactly the record's params;
 *   - every Lean ref resolves to a declaration in the package's Lean tree;
 *   - generatedWith is the line the formatter makes from the record now.
 * For each block whose meta.provenance names a record: the record exists, its
 * id is the block label, the caption ends with the record's Generated-with
 * line, and if the record says a measured value entered the figure
 * (empiricalInputs: true), no theorem, lemma, proposition, corollary or proof
 * block lists the figure in uses[] (measured values never enter a proof).
 *
 * Simulator re-rendering is scripts/figure-from-simulator.mjs --check; it needs
 * a browser, so it is separate from this file-level check.
 */
import { readFileSync, existsSync, readdirSync, statSync } from "node:fs";
import { createHash } from "node:crypto";
import { join, relative } from "node:path";

const ROOT = join(import.meta.dir, "..");
await import(join(ROOT, "simulators/lib/figure-provenance.js"));
const P = (globalThis as any).QouFigureProvenance;

const errors: string[] = [];
const err = (where: string, msg: string) => errors.push(`${where}: ${msg}`);
const sha = (p: string) => createHash("sha256").update(readFileSync(join(ROOT, p))).digest("hex");

function walk(dir: string, out: string[] = []): string[] {
  for (const n of readdirSync(dir)) {
    if (n === "node_modules" || n === "lean" || n.startsWith(".")) continue;
    const p = join(dir, n);
    if (statSync(p).isDirectory()) walk(p, out);
    else if (n.endsWith(".ts")) out.push(p);
  }
  return out;
}

// Blocks that matter here: simulators, figures with a provenance record, and
// anything that might list a figure in uses[]. Import only files that mention them.
const blocks: any[] = [];
for (const f of walk(join(ROOT, "folio"))) {
  const src = readFileSync(f, "utf8");
  if (!/label:\s*"(sim|fig):|generatedFigure\(|"fig:/.test(src)) continue;
  if (f.includes("/schema/") || f.includes("/pipeline/")) continue;
  try {
    const m = await import(f);
    if (m.default && m.default.kind) blocks.push({ ...m.default, _file: relative(ROOT, f) });
  } catch (e) {
    err(relative(ROOT, f), `could not load: ${(e as Error).message}`);
  }
}
const byLabel = new Map(blocks.filter((b) => b.label).map((b) => [b.label, b]));

const LEAN_ROOTS: Record<string, string> = {
  qou: "folio/quantum-observable-universe/lean",
  ugb: "folio/unital-groebner-bases/lean",
  fred2005: "folio/leitner2005-formal-groups/lean",
};
function leanResolves(ref: string): boolean {
  const [pkg, decl] = ref.split(":");
  const root = LEAN_ROOTS[pkg];
  if (!root || !decl) return false;
  const parts = decl.split(".");
  const name = parts[parts.length - 1].replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
  const re = new RegExp(`^\\s*(?:@\\[[^\\]]*\\]\\s*)?(?:private\\s+|protected\\s+|noncomputable\\s+)*(?:theorem|lemma|def|abbrev|structure|class|instance|inductive)\\s+${name}\\b`, "m");
  // Longest module prefix that is a file, then the declaration's last name in it.
  for (let k = parts.length - 1; k >= 1; k--) {
    const file = join(ROOT, root, ...parts.slice(0, k)) + ".lean";
    if (existsSync(file)) return re.test(readFileSync(file, "utf8"));
  }
  return false;
}

const same = (a: Record<string, unknown>, b: Record<string, unknown>) => {
  const ka = Object.keys(a).sort(), kb = Object.keys(b).sort();
  return ka.join() === kb.join() && ka.every((k) => String(a[k]) === String(b[k]));
};

const records = new Map<string, any>();
const figDir = join(ROOT, "figures");
for (const n of readdirSync(figDir).filter((n) => n.endsWith(".provenance.json")).sort()) {
  const where = `figures/${n}`;
  let rec: any;
  try { rec = JSON.parse(readFileSync(join(figDir, n), "utf8")); } catch (e) { err(where, `not JSON: ${(e as Error).message}`); continue; }
  records.set(rec.id, rec);
  for (const m of P.validate(rec)) err(where, m);
  if (rec.id && `${rec.id.replace(/^fig:/, "")}.provenance.json` !== n) err(where, `file name does not match id ${rec.id}`);
  const out = rec.output?.path;
  if (out && !existsSync(join(ROOT, out))) err(where, `output ${out} is missing`);
  else if (out && rec.output.sha256 !== sha(out)) err(where, `output ${out} does not match its recorded sha256`);
  if (rec.output?.pdf && !existsSync(join(ROOT, rec.output.pdf))) err(where, `pdf companion ${rec.output.pdf} is missing`);
  const g = rec.generator || {};
  if (g.path && !existsSync(join(ROOT, g.path))) err(where, `generator ${g.path} is missing`);
  if (!g.commit) err(where, "generator.commit is not recorded (run the generator)");
  for (const [f, h] of Object.entries(g.files || {})) {
    if (!existsSync(join(ROOT, f))) err(where, `generator file ${f} is gone`);
    else if (sha(f) !== h) err(where, `generator file ${f} changed since the figure was made; regenerate it`);
  }
  if ((g.uncommittedChanges || []).length) err(where, `made from uncommitted changes to ${g.uncommittedChanges.join(", ")}; commit, then regenerate`);
  if (g.kind === "simulator") {
    const sim = byLabel.get(g.ref);
    if (!sim) err(where, `no simulator block ${g.ref}`);
    else {
      if (sim.html !== g.path) err(where, `${g.ref} is ${sim.html}, not ${g.path}`);
      if (rec.view) {
        const v = [sim.defaultView, ...(sim.views || [])].find((x: any) => x?.name === rec.view);
        if (!v) err(where, `${g.ref} has no view ${rec.view}`);
        else if (!same(v.params, rec.params)) err(where, `params differ from ${g.ref} view ${rec.view}`);
      }
    }
  }
  for (const r of rec.lean || []) if (!leanResolves(r)) err(where, `Lean ref ${r} does not resolve`);
  if (rec.generatedWith && rec.generatedWith !== P.generatedWith(rec)) err(where, "generatedWith is not the line the record gives now; regenerate");
}

const PROVABLE = new Set(["theorem", "lemma", "proposition", "corollary", "proof"]);
for (const b of blocks) {
  const pv = b.meta?.provenance;
  if (!pv) continue;
  const where = `${b._file} (${b.label})`;
  const rec = [...records.values()].find((r) => `figures/${r.id.replace(/^fig:/, "")}.provenance.json` === pv);
  if (!rec) { err(where, `meta.provenance ${pv} names no record`); continue; }
  if (rec.id !== b.label) err(where, `record id ${rec.id} is not the block label`);
  if (!String(b.caption || "").includes(String(rec.generatedWith).replace(/\$/g, "\\$"))) err(where, "caption does not carry the record's Generated-with line");
  if (rec.empiricalInputs) {
    for (const u of blocks) if (PROVABLE.has(u.kind) && (u.uses || []).includes(b.label)) err(where, `uses measured values and is cited by ${u.kind} ${u.label}`);
  }
}

const n = records.size;
if (errors.length) {
  console.error(errors.join("\n"));
  console.error(`check-figure-provenance: ${errors.length} error(s) over ${n} record(s)`);
  process.exit(1);
}
console.log(`check-figure-provenance: ${n} record(s), ${blocks.filter((b) => b.meta?.provenance).length} citing block(s), all consistent`);
