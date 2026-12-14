#!/usr/bin/env bun
/**
 * Content-QA audit: five criteria the owner asked for on 2026-12-01 ("make appropraite QA reviews to catch
 * these thigns across exsting and futre content vblocks"), relayed by the M_tower lead.
 *
 *   Q1 agent-voiced title     a block title that reads as an agent's question or pitch: it opens with
 *       Why / How / What / Where / When, ends with "?", or uses first or second person ("Why this universe",
 *       "Why Vol(4₁) appears in …").
 *   Q2 not-proved-here        "not proved here", "proof omitted", "beyond the scope of this", "left for
 *       future work" and similar: a gap stated in prose instead of a Lean-pending statement with a link.
 *   Q3 off-vocabulary tier    an epistemic-tier word outside the SKOS vocabularies the paper uses: derivation
 *       status (calibration, derived, conditional, selected, unclassified), agreement (by construction, within
 *       1σ/3σ, discrepant, not compared) and conjecture status (open, attempted, proved, disproved, superseded).
 *       Flags e.g. "speculative", "heuristically derived", "semi-rigorous", "essentially proved",
 *       "morally true", "partially derived", "quasi-derived", "provisionally derived".
 *   Q4 audit prose            process notes in narrative blocks: "owner ruling", bean ids, "PR #nnn",
 *       "sibling session", "swarm", "witness file", "probe script", ISO dates. These belong in authorNotes.
 *   Q5 intro jargon           a specialist term in an introduction that is neither a :refterm nor a link.
 *       An index block (`meta.indexType`, a reference list such as the definition index) is not an
 *       introduction for Q5. A term glossed in a parenthesis where it stands counts as explained, and
 *       "Kron" does not match "Kronheimer" (2026-12-14 jargon audit, owner default 3).
 *
 * Fenced chapters (authors-note) and code-by-design chapters are exempt, as in the voice-leak audit. Inline
 * code and fenced code are skipped. A hit is a candidate for review, not a verdict.
 *
 *   bun run folio/pipeline/qa-content-audit.ts [--json] [--class Q1,Q2,Q3,Q4,Q5]
 *   bun run folio/pipeline/qa-content-audit.ts --ratchet [--init|--shrink]
 */
import { existsSync, readFileSync, writeFileSync } from "node:fs";
import { relative } from "node:path";
import { CODE_BY_DESIGN, FENCED_CHAPTERS, INTRO_NAME_RE, readingOrder } from "./voice-leak-audit";

export type QaClass = "Q1" | "Q2" | "Q3" | "Q4" | "Q5";
export interface QaHit { cls: QaClass; sub: string; line: number; text: string }
export const PAPER = "folio/quantum-observable-universe";
export const BASELINE = "folio/pipeline/qa-content-baseline.json";

const TITLE_RES: { sub: string; re: RegExp }[] = [
  { sub: "question-word", re: /^\s*(?:\*\*)?(Why|How|What|Where|When)\b/ },
  { sub: "question-mark", re: /\?\s*$/ },
  { sub: "person", re: /\b(we|our|us|let's|you|your)\b/i },
];

const NOT_PROVED_RE =
  /\b(?:not (?:proved|proven|shown|established|derived) here|proof (?:is )?omitted|we do not prove|is not proved in this (?:paper|section|chapter)|beyond the scope of this (?:paper|section|chapter|work)|left (?:for|to) future work)\b/gi;

const TIER_RES: { sub: string; re: RegExp }[] = [
  { sub: "speculative", re: /\bspeculative(?:ly)?\b/gi },
  { sub: "heuristic-status", re: /\bheuristic(?:ally)? (?:derived|proved|established|justified)\b/gi },
  { sub: "semi-rigorous", re: /\bsemi-rigorous(?:ly)?\b/gi },
  { sub: "essentially-proved", re: /\b(?:essentially|effectively|morally|almost) (?:proved|proven|derived|established|true)\b/gi },
  { sub: "partial-derived", re: /\b(?:partially|quasi-|semi-|near-|provisionally|tentatively) ?derived\b/gi },
];

const AUDIT_RES: { sub: string; re: RegExp }[] = [
  { sub: "owner-ruling", re: /\bowner(?:'s)? (?:ruling|card|directive|decision)\b/gi },
  // a bean id is exactly four characters; a block label such as `prop:qou-flat-d4-…` continues with `-` and is not one
  { sub: "bean-id", re: /\bbean `?qou-[a-z0-9]{4}(?![\w-])|(?<![:#\w-])qou-[a-z0-9]{4}(?![\w-])/gi },
  { sub: "pr-number", re: /\bPR #\d{2,}\b|\b(?:this|the) PR\b/gi },
  { sub: "agent-process", re: /\b(?:sibling (?:session|agent)|swarm|subagent|session_[0-9A-Za-z]+)\b/gi },
  { sub: "repo-artefact", re: /\b(?:witness file|probe script|probe file|\.witness\.json)\b/gi },
  { sub: "iso-date", re: /\b20\d\d-\d\d-\d\d\b/g },
];

const JARGON = [
  "Iwahori", "Hecke", "Wedderburn", "Ocneanu", "Temperley", "Gröbner", "Shirshov", "Hochschild", "Tannaka",
  "Reshetikhin", "Turaev", "Kashaev", "Habiro", "Jones–Wenzl", "Schur–Weyl", "spectral sequence",
  "cohomolog", "Frobenius", "Markov trace", "Kron", "Plancherel", "Molien", "Bratteli", "Littlewood–Richardson",
];

/**
 * Where a term occurs. "Kron" (Kron reduction, Kron–Schur) is not the start of "Kronheimer" or "Kronecker";
 * the other terms keep their substring match ("cohomolog" is a stem on purpose).
 */
function termRe(j: string): RegExp {
  const esc = j.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
  return new RegExp(j === "Kron" ? `${esc}(?![a-z])` : esc, "g");
}
/**
 * The term is glossed in plain words where it stands: within two words of it comes a parenthesis holding
 * at least three words of prose, e.g. "Kron reduction (the Schur complement that eliminates interior
 * vertices)" or "cohomological scope ($H^2(\Sigma, \cdot) = 0$ on a one-dimensional curve)". An acronym
 * such as "(GPMT)", a bare formula or a pointer such as "(cited premise, former N13)" is not a gloss. 2026-12-14 jargon audit, owner default 3.
 */
function glossedAt(line: string, j: string): boolean {
  for (const m of line.matchAll(termRe(j))) {
    const rest = line.slice(m.index! + m[0].length);
    const g = /^[\p{L}’'–-]*(?:\s+[\p{L}][\p{L}’'–-]*){0,2}\s+\(((?:[^()]|\([^()]*\))*)\)/u.exec(rest);
    if (!g || /^\s*(?:cited|see|cf\b|former|from|item|eq)/i.test(g[1]!)) continue; // a pointer, not a gloss
    if ((g[1]!.replace(/\$[^$]*\$/g, " ").match(/\p{L}{2,}/gu) ?? []).length >= 3) return true;
  }
  return false;
}

function prose(src: string): string[] {
  // blank out fenced code and inline code; keep line numbers
  let fenced = false;
  return src.split("\n").map((l) => {
    if (/^\s*```/.test(l)) { fenced = !fenced; return ""; }
    return fenced ? "" : l.replace(/`[^`]*`/g, " ");
  });
}

function stripLinked(l: string): string {
  // remove :refterm[..]{..}, :defterm[..]{..} and [text](#..) so linked jargon is not counted
  return l.replace(/:(?:ref|def)term\[[^\]]*\]\{[^}]*\}/g, " ").replace(/\[[^\]]*\]\(#[^)]*\)/g, " ");
}

export function scanBlock(md: string, opts: { title?: string; intro?: boolean }): QaHit[] {
  const hits: QaHit[] = [];
  if (opts.title)
    for (const { sub, re } of TITLE_RES) {
      const m = opts.title.match(re);
      if (m) { hits.push({ cls: "Q1", sub, line: 0, text: opts.title.slice(0, 80) }); break; }
    }
  prose(md).forEach((raw, i) => {
    const line = i + 1;
    for (const m of raw.matchAll(NOT_PROVED_RE)) hits.push({ cls: "Q2", sub: "not-proved-here", line, text: m[0] });
    // a link target (`](speculative-open-problems:conj:…)`, `](#sec:surreal-speculative)`) names a paper or an anchor, not a tier
    const tierText = raw.replace(/\]\([^)]*\)/g, "]()");
    for (const { sub, re } of TIER_RES) for (const m of tierText.matchAll(re)) hits.push({ cls: "Q3", sub, line, text: m[0] });
    for (const { sub, re } of AUDIT_RES) for (const m of raw.matchAll(re)) hits.push({ cls: "Q4", sub, line, text: m[0] });
  });
  if (opts.intro) {
    // one hit per specialist term that appears in the introduction but is never a :refterm or link there
    const lines = prose(md);
    const linkedText = lines.map((l) => (l.match(/:(?:ref|def)term\[[^\]]*\]|\[[^\]]*\]\(#[^)]*\)/g) ?? []).join(" ")).join(" ");
    for (const j of JARGON) {
      if (termRe(j).test(linkedText)) continue;
      if (lines.some((l) => glossedAt(l, j))) continue;
      const i = lines.findIndex((l) => termRe(j).test(stripLinked(l.replace(/\$[^$]*\$/g, " "))));
      if (i >= 0) hits.push({ cls: "Q5", sub: "intro-jargon", line: i + 1, text: j });
    }
  }
  return hits;
}

/** A block whose manifest declares `meta.indexType`: a generated reference list, not prose. */
export function isIndexBlock(tsSrc: string): boolean {
  return /\bindexType\s*:/.test(tsSrc);
}

export interface QaReport { file: string; chapter: string; hits: QaHit[] }

export async function audit(paperDir = PAPER, classes = new Set<QaClass>(["Q1", "Q2", "Q3", "Q4", "Q5"])): Promise<QaReport[]> {
  const order = await readingOrder(paperDir);
  const out: QaReport[] = [];
  for (const b of order) {
    if (FENCED_CHAPTERS.has(b.chapter) || CODE_BY_DESIGN.has(b.chapter)) continue;
    if (!existsSync(b.md)) continue;
    const ts = b.md.replace(/\.md$/, ".ts");
    const tsSrc = existsSync(ts) ? readFileSync(ts, "utf8") : "";
    const title = tsSrc.match(/\btitle:\s*"((?:[^"\\]|\\.)*)"/)?.[1];
    // An index block (`meta.indexType`, e.g. notation/definition-index) opens its section but is a
    // reference list of every definition, not an introduction a reader reads: its rows name the terms
    // they index, so Q5 flagged each one (bean qou-wwb2). It is not an introduction for Q5.
    const intro = (!!b.intro || INTRO_NAME_RE.test(b.name)) && !isIndexBlock(tsSrc);
    const hits = scanBlock(readFileSync(b.md, "utf8"), { title, intro }).filter((h) => classes.has(h.cls));
    if (hits.length) out.push({ file: relative(process.cwd(), b.md), chapter: b.chapter, hits });
  }
  return out;
}

// ── ratchet (same contract as voice-leak-ratchet: counts may only go down) ──
type Counts = Record<string, Record<string, number>>;
export async function liveCounts(paperDir = PAPER): Promise<Counts> {
  const out: Counts = {};
  for (const r of await audit(paperDir))
    for (const h of r.hits) {
      const k = `${h.cls}:${h.sub}`;
      (out[r.file] ??= {})[k] = (out[r.file]![k] ?? 0) + 1;
    }
  return out;
}
function sorted(c: Counts): Counts {
  const o: Counts = {};
  for (const f of Object.keys(c).sort()) { o[f] = {}; for (const k of Object.keys(c[f]!).sort()) o[f]![k] = c[f]![k]!; }
  return o;
}
function write(c: Counts) {
  writeFileSync(BASELINE, JSON.stringify({ schema: "qa-content-baseline/v1", note: "Draining ratchet: counts may only go down. Edit only with `qa-content-audit.ts --ratchet --shrink`.", counts: sorted(c) }, null, 1) + "\n");
}
function totals(c: Counts): Record<string, number> {
  const t: Record<string, number> = {};
  for (const ks of Object.values(c)) for (const [k, n] of Object.entries(ks)) { const cls = k.split(":")[0]!; t[cls] = (t[cls] ?? 0) + n; }
  return t;
}

if (import.meta.main) {
  const args = process.argv.slice(2);
  if (args.includes("--ratchet")) {
    const live = await liveCounts();
    if (args.includes("--init")) {
      if (existsSync(BASELINE)) { console.error(`qa-content: ${BASELINE} exists; use --shrink`); process.exit(2); }
      write(live); console.log(`qa-content: baseline written ${JSON.stringify(totals(live))}`); process.exit(0);
    }
    if (!existsSync(BASELINE)) { console.error(`qa-content: no baseline at ${BASELINE}`); process.exit(2); }
    const base: Counts = JSON.parse(readFileSync(BASELINE, "utf8")).counts;
    const grown: string[] = []; const drained: string[] = [];
    for (const [f, ks] of Object.entries(live)) for (const [k, n] of Object.entries(ks)) if (n > (base[f]?.[k] ?? 0)) grown.push(`${f}  ${k}: ${base[f]?.[k] ?? 0} -> ${n}`);
    for (const [f, ks] of Object.entries(base)) for (const [k, b] of Object.entries(ks)) if ((live[f]?.[k] ?? 0) < b) drained.push(`${f}  ${k}`);
    if (args.includes("--shrink")) {
      const s: Counts = {};
      for (const [f, ks] of Object.entries(base)) for (const [k, b] of Object.entries(ks)) { const n = Math.min(b, live[f]?.[k] ?? 0); if (n > 0) (s[f] ??= {})[k] = n; }
      write(s);
    }
    for (const g of grown) console.log(`NEW  ${g}`);
    console.log(`qa-content: ${grown.length} new count(s); ${drained.length} drained; live ${JSON.stringify(totals(live))}`);
    process.exit(grown.length ? 1 : 0);
  }
  const ci = args.indexOf("--class");
  const classes = new Set<QaClass>((ci >= 0 ? args[ci + 1]! : "Q1,Q2,Q3,Q4,Q5").split(",") as QaClass[]);
  const reports = await audit(PAPER, classes);
  if (args.includes("--json")) console.log(JSON.stringify(reports, null, 1));
  else {
    for (const r of reports) for (const h of r.hits) console.log(`${r.file}:${h.line}  ${h.cls}:${h.sub}  ${h.text}`);
    const t: Record<string, number> = {};
    for (const r of reports) for (const h of r.hits) t[h.cls] = (t[h.cls] ?? 0) + 1;
    console.log(`qa-content: ${JSON.stringify(t)} over ${reports.length} file(s)`);
  }
}
