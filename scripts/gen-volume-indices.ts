#!/usr/bin/env bun
/**
 * Generate the per-volume definition and notation indices, and the primary
 * "where each notation is introduced" list, for Annex F (owner request
 * 2026-11-28: one primary notation index at the end of the paper, plus
 * definition and notation indices for each MEQOU volume).
 *
 *   bun scripts/gen-volume-indices.ts          # write the .md bodies
 *   bun scripts/gen-volume-indices.ts --check  # exit 1 if any would change
 *
 * Writes, under folio/meqou-annexes/notation/:
 *   notation-sources.md       every notation block in the paper, by volume
 *   volume-index-<n>.md       for each volume n in meqou-volumes.ts: its
 *                             definitions (with Lean names) and its notation
 *                             blocks
 *   definition-index.md       only its Lean column is rewritten: each
 *                             declaration links to its rendered page
 *
 * Only the .md bodies are generated. The .ts manifests are hand-written and
 * listed in notation/notation.ts. Blocks are read from the chapter manifests,
 * so a block that is on disk but in no section is not indexed.
 *
 * A block counts as NOTATION when its tags include "notation", or its title
 * names notation, conventions or a cheat sheet. Data-table children
 * (`tbl:*-data`) are folded into their parent. The rule is lexical and
 * deliberately simple; tag a block "notation" to add it.
 *
 * Every Lean name is a link to the declaration in the published Lean render
 * (scripts/lean-doc-links.ts). A lean.ref that names no declaration or
 * module of the Lean sources stays plain text: `--unresolved` lists those
 * refs (and counts the ones the mounted render does not hold yet),
 * `--unresolved-count` prints their number for the lint ratchet
 * (scripts/lint-gates.sh `lean-refs`), and `--check-refs` exits 1 while any
 * remain.
 *
 * Volume membership comes from meqou-volumes.ts (draft qou#10075). An annex
 * is listed with the volume it travels with. Annex F itself is not indexed.
 */
import { readFileSync, writeFileSync, existsSync } from "node:fs";
import { join } from "node:path";
import { meqouVolumes, annexes } from "../folio/meqou-foundations/meqou-volumes";
import { leanCell, leanLinker } from "./lean-doc-links";

// MEQOU is five papers (owner rulings 2026-12-29); the indices live in the
// Annexes paper's notation chapter.
const folioDir = join(import.meta.dir, "..", "folio");
const MEQOU_PAPERS = ["meqou-foundations", "meqou-geometry-and-mass", "meqou-standard-model", "meqou-empirics", "meqou-annexes"];
const manifest = { chapters: [] as { dir: string; paper: string }[] };
for (const p of MEQOU_PAPERS)
  for (const c of (await import(join(folioDir, p, `${p}.ts`))).default.chapters as { dir: string }[])
    manifest.chapters.push({ dir: c.dir, paper: p });
const outDir = join(folioDir, "meqou-annexes", "notation");
/** A link target from the Annexes paper: another paper's label is `paper:label`. */
const at = (e: Entry, label: string) => (e.paper === "meqou-annexes" ? label : `${e.paper}:${label}`);
const check = process.argv.includes("--check");

interface Entry {
  chapter: string;
  paper: string;
  chapterTitle: string;
  chapterLabel: string;
  section: string;
  label: string;
  kind: string;
  title: string;
  lean?: string;
  tags: string[];
}

const SKIP_CHAPTERS = new Set(["notation"]);

async function collect(): Promise<Entry[]> {
  const entries: Entry[] = [];
  for (const ref of manifest.chapters) {
    if (SKIP_CHAPTERS.has(ref.dir)) continue;
    const chDir = join(folioDir, ref.paper, ref.dir);
    const ch = (await import(join(chDir, `${ref.dir}.ts`))).default;
    const visit = async (s: any) => {
      for (const name of s.blocks ?? []) {
        const p = join(chDir, `${name}.ts`);
        if (!existsSync(p)) continue;
        const b = (await import(p)).default;
        if (!b?.label) continue;
        entries.push({
          chapter: ref.dir,
          paper: ref.paper,
          chapterTitle: ch.title,
          chapterLabel: ch.label,
          section: s.title ?? "",
          label: b.label,
          kind: b.kind ?? "",
          title: (b.title ?? "").trim(),
          lean: b.lean?.ref,
          tags: b.tags ?? [],
        });
      }
      for (const sub of s.subsections ?? []) if (Array.isArray(sub.blocks)) await visit(sub);
    };
    for (const s of ch.sections) await visit(s);
  }
  return entries;
}

const isNotation = (e: Entry) =>
  !/^tbl:.*-data$/.test(e.label) &&
  (e.tags.includes("notation") || /notation|conventions|cheat sheet/i.test(e.title));

/** One table cell: no pipes, no newlines. */
const cell = (s: string) => s.replace(/\|/g, "\\|").replace(/\s+/g, " ").trim();
/** A long title (over 90 characters) is cut at its first ": " or ". ". */
const shortTitle = (s: string) => {
  const t = cell(s);
  if (t.length <= 90) return t;
  const i = t.search(/[.:] /);
  return i > 10 ? t.slice(0, i) : t;
};
const plural = (k: number, w: string) => `${k} ${w}${k === 1 ? "" : "s"}`;
const linker = leanLinker(join(import.meta.dir, ".."));
const leanName = (ref?: string) => leanCell(linker, ref);

function volumeOf(dir: string): string | undefined {
  for (const v of meqouVolumes) if (v.chapters.includes(dir)) return v.number;
  return annexes[dir];
}

function chapterOrder(n: string): string[] {
  const v = meqouVolumes.find((x) => x.number === n)!;
  const annexDirs = Object.keys(annexes).filter((d) => annexes[d] === n && !SKIP_CHAPTERS.has(d));
  return [...v.chapters, ...annexDirs];
}

const volumeHeading = (n: string) => {
  const v = meqouVolumes.find((x) => x.number === n)!;
  return `Volume ${v.number}: ${v.title}`;
};

const HEADER =
  "<!-- Generated by scripts/gen-volume-indices.ts. Do not edit by hand; re-run the script. -->\n\n";

function notationSources(all: Entry[]): string {
  const lines: string[] = [HEADER];
  const notes = all.filter(isNotation);
  lines.push(
    `The symbol register above is the primary notation index. Notation that a chapter fixes for its own use is introduced where it is used. This list links all ${notes.length} of those places, grouped by volume, so the register and the chapters can be read together.\n`,
  );
  for (const v of meqouVolumes) {
    const inVol = chapterOrder(v.number).flatMap((d) => notes.filter((e) => e.chapter === d));
    if (!inVol.length) continue;
    lines.push(`### ${volumeHeading(v.number)}\n`);
    lines.push("| Notation | Where | Chapter |");
    lines.push("|----------|-------|---------|");
    for (const e of inVol)
      lines.push(`| ${shortTitle(e.title)} | [${e.label}](#${at(e, e.label)}) | [${cell(e.chapterTitle)}](#${at(e, e.chapterLabel)}) |`);
    lines.push("");
  }
  return lines.join("\n");
}

function volumeIndex(n: string, all: Entry[]): string {
  const dirs = chapterOrder(n);
  const inVol = dirs.flatMap((d) => all.filter((e) => e.chapter === d));
  const defs = inVol.filter((e) => e.kind === "definition");
  const notes = inVol.filter(isNotation);
  const chapters = dirs
    .map((d) => inVol.find((e) => e.chapter === d))
    .filter((e): e is Entry => !!e)
    .map((e) => `[${cell(e.chapterTitle)}](#${at(e, e.chapterLabel)})`);
  const lines: string[] = [HEADER];
  lines.push(
    `This volume covers ${chapters.join(", ")}. It has ${plural(defs.length, "definition")} and ${plural(notes.length, "notation block")}. The [glossary](#sec:glossary-monoidal) and the [index of definitions](#sec:definition-index) cover the whole paper.\n`,
  );
  if (defs.length) {
    lines.push("#### Definitions\n");
    lines.push("| Definition | Title | Chapter | Lean |");
    lines.push("|------------|-------|---------|------|");
    for (const e of [...defs].sort((a, b) => a.title.localeCompare(b.title)))
      lines.push(`| [${e.label}](#${at(e, e.label)}) | ${shortTitle(e.title)} | ${cell(e.chapterTitle)} | ${leanName(e.lean)} |`);
    lines.push("");
  }
  if (notes.length) {
    lines.push("#### Notation\n");
    lines.push("| Notation | Where | Chapter |");
    lines.push("|----------|-------|---------|");
    for (const e of notes)
      lines.push(`| ${shortTitle(e.title)} | [${e.label}](#${at(e, e.label)}) | ${cell(e.chapterTitle)} |`);
    lines.push("");
  }
  return lines.join("\n");
}

export const volumeSlug = (n: string) => `volume-index-${n.toLowerCase()}`;

const all = await collect();
const unmapped = [...new Set(all.map((e) => e.chapter))].filter((d) => !volumeOf(d));
if (unmapped.length) {
  console.error(`chapters in no volume: ${unmapped.join(", ")}`);
  process.exit(1);
}

const outputs: [string, string][] = [["notation-sources.md", notationSources(all)]];
// A volume with no definitions and no notation (today Volume 0) gets no index.
const indexed = (n: string) =>
  all.some((e) => chapterOrder(n).includes(e.chapter) && (e.kind === "definition" || isNotation(e)));
for (const v of meqouVolumes)
  if (indexed(v.number)) outputs.push([`${volumeSlug(v.number)}.md`, volumeIndex(v.number, all)]);

/**
 * The index of definitions (notation/definition-index.md) is written by the
 * platform's generate-index; here only its Lean column is rewritten, row by
 * row, from each block's lean.ref. A row whose label is not a block is left.
 */
const orphanRows: string[] = [];
/** Every block label in the paper's directory, notation chapter included. An old
 *  label kept in `renamedFrom` does not count: the render defines no anchor for it. */
const allLabels = new Set<string>();
for (const p of MEQOU_PAPERS)
  for (const f of new Bun.Glob("**/*.ts").scanSync(join(folioDir, p))) {
    const m = /\blabel:\s*"([^"]+)"/.exec(readFileSync(join(folioDir, p, f), "utf8"));
    if (m) allLabels.add(m[1]!);
  }
function linkDefinitionIndex(cur: string): string {
  const leanOf = new Map(all.map((e) => [e.label, e.lean]));
  return cur
    .split("\n")
    .map((line) => {
      const m = /^\| \[([^\]]+)\]\(#[^)]+\) \|(.*)\| ([^|]*) \|$/.exec(line);
      if (m && !allLabels.has(m[1]!)) orphanRows.push(m[1]!);
      if (!m || !leanOf.has(m[1]!)) return line;
      return `${line.slice(0, line.length - m[3]!.length - 2)}${leanName(leanOf.get(m[1]!))} |`;
    })
    .join("\n");
}
const defIndex = join(outDir, "definition-index.md");
const DEF_INDEX_MARK =
  "<!-- Generated by folio-assistant-sci/pipeline/generate-index.ts; Lean column by scripts/gen-volume-indices.ts. Do not edit by hand. -->";
const markDefIndex = (s: string) => (s.startsWith("<!-- Generated by") ? s : `${DEF_INDEX_MARK}\n\n${s}`);
if (existsSync(defIndex))
  outputs.push(["definition-index.md", markDefIndex(linkDefinitionIndex(readFileSync(defIndex, "utf8")))]);

if (process.argv.includes("--unresolved-count")) {
  console.log(linker.unresolved.size);
  process.exit(0);
}
if (process.argv.includes("--unresolved")) {
  for (const r of [...linker.unresolved].sort()) console.log(r);
  console.log(`${linker.unresolved.size} Lean ref(s) name no declaration or module of the Lean sources`);
  if (linker.notRendered)
    console.log(`${linker.notRendered.size} more resolve in the sources but are not in the mounted Lean store (its render is older)`);
  process.exit(0);
}

let stale = 0;
for (const [f, body] of outputs) {
  const p = join(outDir, f);
  const cur = existsSync(p) ? readFileSync(p, "utf8") : "";
  if (cur === body) continue;
  stale++;
  if (check) console.error(`stale: notation/${f}`);
  else writeFileSync(p, body);
}
console.log(
  `${all.length} blocks read; ${all.filter((e) => e.kind === "definition").length} definitions, ` +
    `${all.filter(isNotation).length} notation blocks; ${stale} of ${outputs.length} files ${check ? "stale" : "written"}`,
);
if (linker.unresolved.size)
  console.error(`${linker.unresolved.size} Lean ref(s) name no declaration or module of the Lean sources (--unresolved lists them)`);
// A row that names no block of the paper prints as a broken reference in the
// notation chapter (61 of them on 2026-12-23, after renames and demotions).
// The index is regenerated by the platform's generate-index; this only says so.
if (orphanRows.length) {
  console.error(
    `${orphanRows.length} definition-index row(s) name no block of the paper (e.g. ${orphanRows.slice(0, 3).join(", ")}): ` +
      "regenerate notation/definition-index.md with folio-assistant-sci/pipeline/generate-index.ts",
  );
  if (check) process.exit(1);
}
if (check && stale) process.exit(1);
if (process.argv.includes("--check-refs") && linker.unresolved.size) process.exit(1);
