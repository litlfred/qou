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
 * Writes, under folio/quantum-observable-universe/notation/:
 *   notation-sources.md       every notation block in the paper, by volume
 *   volume-index-<n>.md       for each volume n in meqou-volumes.ts, and
 *                             volume-index-appendices.md for the Appendices
 *                             part: its definitions (with Lean names) and
 *                             its notation blocks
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
 * Volume membership comes from meqou-volumes.ts. The appendices are a part of
 * their own (owner, 2026-12-10) and get their own index. Annex F itself is
 * not indexed.
 */
import { readFileSync, writeFileSync, existsSync } from "node:fs";
import { join } from "node:path";
import manifest from "../folio/quantum-observable-universe/quantum-observable-universe";
import { meqouVolumes, appendices, APPENDICES_TITLE } from "../folio/quantum-observable-universe/meqou-volumes";
import { leanCell, leanLinker } from "./lean-doc-links";

const paperDir = join(import.meta.dir, "..", "folio", "quantum-observable-universe");
const outDir = join(paperDir, "notation");
const check = process.argv.includes("--check");

interface Entry {
  chapter: string;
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
  for (const ref of manifest.chapters as { dir: string }[]) {
    if (SKIP_CHAPTERS.has(ref.dir)) continue;
    const chDir = join(paperDir, ref.dir);
    const ch = (await import(join(chDir, `${ref.dir}.ts`))).default;
    const visit = async (s: any) => {
      for (const name of s.blocks ?? []) {
        const p = join(chDir, `${name}.ts`);
        if (!existsSync(p)) continue;
        const b = (await import(p)).default;
        if (!b?.label) continue;
        entries.push({
          chapter: ref.dir,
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

/** The indexed parts: each volume, then the Appendices. */
const APPENDICES = "appendices";
const parts: { number: string; heading: string; chapters: string[] }[] = [
  ...meqouVolumes.map((v) => ({ number: v.number, heading: `Volume ${v.number}: ${v.title}`, chapters: v.chapters })),
  { number: APPENDICES, heading: APPENDICES_TITLE, chapters: appendices.filter((d) => !SKIP_CHAPTERS.has(d)) },
];

function volumeOf(dir: string): string | undefined {
  return parts.find((p) => p.chapters.includes(dir))?.number;
}

const chapterOrder = (n: string): string[] => parts.find((x) => x.number === n)!.chapters;

const volumeHeading = (n: string) => parts.find((x) => x.number === n)!.heading;

const HEADER =
  "<!-- Generated by scripts/gen-volume-indices.ts. Do not edit by hand; re-run the script. -->\n\n";

function notationSources(all: Entry[]): string {
  const lines: string[] = [HEADER];
  const notes = all.filter(isNotation);
  lines.push(
    `The symbol register above is the primary notation index. Notation that a chapter fixes for its own use is introduced where it is used. This list links all ${notes.length} of those places, grouped by volume, so the register and the chapters can be read together.\n`,
  );
  for (const v of parts) {
    const inVol = chapterOrder(v.number).flatMap((d) => notes.filter((e) => e.chapter === d));
    if (!inVol.length) continue;
    lines.push(`### ${volumeHeading(v.number)}\n`);
    lines.push("| Notation | Where | Chapter |");
    lines.push("|----------|-------|---------|");
    for (const e of inVol)
      lines.push(`| ${shortTitle(e.title)} | [${e.label}](#${e.label}) | [${cell(e.chapterTitle)}](#${e.chapterLabel}) |`);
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
    .map((e) => `[${cell(e.chapterTitle)}](#${e.chapterLabel})`);
  const lines: string[] = [HEADER];
  lines.push(
    `${n === APPENDICES ? "This index covers the appendices" : "This volume covers"} ${chapters.join(", ")}. It has ${plural(defs.length, "definition")} and ${plural(notes.length, "notation block")}. The [glossary](#sec:glossary-monoidal) and the [index of definitions](#sec:definition-index) cover the whole paper.\n`,
  );
  if (defs.length) {
    lines.push("#### Definitions\n");
    lines.push("| Definition | Title | Chapter | Lean |");
    lines.push("|------------|-------|---------|------|");
    for (const e of [...defs].sort((a, b) => a.title.localeCompare(b.title)))
      lines.push(`| [${e.label}](#${e.label}) | ${shortTitle(e.title)} | ${cell(e.chapterTitle)} | ${leanName(e.lean)} |`);
    lines.push("");
  }
  if (notes.length) {
    lines.push("#### Notation\n");
    lines.push("| Notation | Where | Chapter |");
    lines.push("|----------|-------|---------|");
    for (const e of notes)
      lines.push(`| ${shortTitle(e.title)} | [${e.label}](#${e.label}) | ${cell(e.chapterTitle)} |`);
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
// A volume with chapters but no definitions and no notation gets no index,
// unless notation/ already holds its index block (a volume whose chapters are
// written before its definitions arrive, as Volume III's section openers are):
// that block then lists the chapters. A volume with no chapters in the paper
// keeps its index block, which says so.
const indexed = (n: string) =>
  all.some((e) => chapterOrder(n).includes(e.chapter) && (e.kind === "definition" || isNotation(e))) ||
  (chapterOrder(n).length > 0 && existsSync(join(outDir, `${volumeSlug(n)}.ts`)));
for (const v of parts)
  if (indexed(v.number)) outputs.push([`${volumeSlug(v.number)}.md`, volumeIndex(v.number, all)]);
  else if (!v.chapters.length)
    outputs.push([`${volumeSlug(v.number)}.md`, `${HEADER}No chapter of this volume is in this version of the paper.\n`]);

/**
 * The index of definitions (notation/definition-index.md) is written by the
 * platform's generate-index; here only its Lean column is rewritten, row by
 * row, from each block's lean.ref. A row whose label is not a block is left.
 */
function linkDefinitionIndex(cur: string): string {
  const leanOf = new Map(all.map((e) => [e.label, e.lean]));
  return cur
    .split("\n")
    .map((line) => {
      const m = /^\| \[([^\]]+)\]\(#[^)]+\) \|(.*)\| ([^|]*) \|$/.exec(line);
      if (!m || !leanOf.has(m[1]!)) return line;
      return `${line.slice(0, line.length - m[3]!.length - 2)}${leanName(leanOf.get(m[1]!))} |`;
    })
    .join("\n");
}
const defIndex = join(outDir, "definition-index.md");
if (existsSync(defIndex)) outputs.push(["definition-index.md", linkDefinitionIndex(readFileSync(defIndex, "utf8"))]);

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
if (check && stale) process.exit(1);
if (process.argv.includes("--check-refs") && linker.unresolved.size) process.exit(1);
