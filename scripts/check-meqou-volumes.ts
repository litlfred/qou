#!/usr/bin/env bun
/**
 * Check the volume map against the paper (owner rulings 2026-11-28 and
 * 2026-12-18: front matter, then Volumes I Mechanics, II The Standard Model and Matter, III
 * Empirics).
 *
 *   bun scripts/check-meqou-volumes.ts            # report
 *   bun scripts/check-meqou-volumes.ts --strict   # also fail on forward edges
 *
 * 1. Coverage (always blocking): every chapter in the paper manifest is in
 *    exactly one volume or annex, and the map names no chapter the manifest
 *    lacks.
 * 2. Forward dependencies across volumes (report; blocking with --strict): a
 *    block whose `uses[]` names a block in a LATER volume. These are what stop
 *    a volume from being built on its own.
 * 3. Comparison quarantine (report; blocking with --strict): a block outside a
 *    comparison chapter whose `uses[]` names a block inside one. Since
 *    2026-12-18 every chapter of Volume III is a comparison chapter.
 *
 * Labels and `uses[]` are read from each block's `.ts` manifest by regex, the
 * same way the platform's readme-toc reads chapter lists. Annex chapters are
 * not scanned for edges.
 */
import { readFileSync, readdirSync, statSync } from "node:fs";
import { join } from "node:path";
import { meqouVolumes, annexes } from "../folio/meqou-foundations/meqou-volumes";

// MEQOU is five papers (owner rulings 2026-12-29); a chapter lives in the
// folder of the paper that lists it, and a cross-paper `uses` entry is written
// `paper-dir:label`.
export const MEQOU_PAPERS = [
  "meqou-foundations",
  "meqou-geometry-and-mass",
  "meqou-standard-model",
  "meqou-empirics",
  "meqou-annexes",
];
const folioDir = join(import.meta.dir, "..", "folio");
const paperOf = new Map<string, string>();
const manifest = { chapters: [] as { dir: string }[] };
for (const p of MEQOU_PAPERS) {
  const m = (await import(join(folioDir, p, `${p}.ts`))).default;
  for (const c of m.chapters as { dir: string }[]) {
    manifest.chapters.push(c);
    paperOf.set(c.dir, p);
  }
}
const unqualify = (l: string) => l.replace(/^meqou-[a-z-]+:/, "");
const strict = process.argv.includes("--strict");
let failed = false;

// 1. Coverage
const manifestDirs: string[] = manifest.chapters.map((c: { dir: string }) => c.dir);
const seen = new Map<string, string>();
for (const v of meqouVolumes)
  for (const d of v.chapters) {
    if (seen.has(d)) {
      console.error(`coverage: ${d} is in volume ${seen.get(d)} and ${v.number}`);
      failed = true;
    }
    seen.set(d, v.number);
  }
for (const d of Object.keys(annexes)) {
  if (seen.has(d)) {
    console.error(`coverage: ${d} is both an annex and in volume ${seen.get(d)}`);
    failed = true;
  }
  seen.set(d, `annex(${annexes[d]})`);
}
for (const d of manifestDirs)
  if (!seen.has(d)) {
    console.error(`coverage: manifest chapter ${d} is in no volume`);
    failed = true;
  }
for (const d of seen.keys())
  if (!manifestDirs.includes(d)) {
    console.error(`coverage: map names ${d}, which the manifest does not list`);
    failed = true;
  }
console.log(`coverage: ${manifestDirs.length} manifest chapters, ${seen.size} mapped`);

// 2 + 3. Edges
const volIndex = new Map<string, number>();
const comparison = new Set<string>();
meqouVolumes.forEach((v, i) => {
  for (const d of v.chapters) volIndex.set(d, i);
  for (const d of v.comparison ?? []) comparison.add(d);
});

function tsFiles(dir: string): string[] {
  const out: string[] = [];
  for (const name of readdirSync(dir)) {
    const p = join(dir, name);
    if (statSync(p).isDirectory()) out.push(...tsFiles(p));
    else if (name.endsWith(".ts")) out.push(p);
  }
  return out;
}

const chapterOf = new Map<string, string>();
const usesOf = new Map<string, string[]>();
for (const d of volIndex.keys()) {
  for (const f of tsFiles(join(folioDir, paperOf.get(d)!, d))) {
    const src = readFileSync(f, "utf8");
    const m = src.match(/\blabel:\s*"([^"]+)"/);
    if (!m) continue;
    chapterOf.set(m[1], d);
    const u = src.match(/\buses:\s*\[([^\]]*)\]/s);
    usesOf.set(m[1], u ? [...u[1].matchAll(/"([^"]+)"/g)].map((x) => unqualify(x[1])) : []);
  }
}

const forward = new Map<string, number>();
let forwardTotal = 0;
let forwardProvable = 0;
let quarantine = 0;
const provable = /^(def|thm|prop|lem|cor):/;
for (const [label, uses] of usesOf) {
  const from = chapterOf.get(label)!;
  // Summary chapters (the front matter) cite every volume; their citations
  // are not forward dependencies (owner rulings 2026-12-18 and 2026-12-29).
  if (meqouVolumes[volIndex.get(from)!].summary?.includes(from)) continue;
  for (const dep of uses) {
    const to = chapterOf.get(dep);
    if (!to) continue;
    if (volIndex.get(to)! > volIndex.get(from)!) {
      forwardTotal++;
      if (provable.test(label)) forwardProvable++;
      const k = `${from} -> ${to}`;
      forward.set(k, (forward.get(k) ?? 0) + 1);
    }
    if (comparison.has(to) && !comparison.has(from)) quarantine++;
  }
}

console.log(
  `forward edges across volumes: ${forwardTotal} (${forwardProvable} from definition or provable blocks)`,
);
for (const [k, n] of [...forward].sort((a, b) => b[1] - a[1]).slice(0, 10))
  console.log(`  ${String(n).padStart(4)}  ${k}`);
console.log(`edges into a comparison chapter from outside it: ${quarantine}`);

if (strict && (forwardTotal > 0 || quarantine > 0)) failed = true;
process.exit(failed ? 1 : 0);
