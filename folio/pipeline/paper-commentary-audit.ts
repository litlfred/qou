#!/usr/bin/env bun
/**
 * Paper-commentary audit — audit / agent-discussion commentary in paper prose.
 *
 * Paper prose (`folio/<paper>/**\/*.md`) carries mathematics and, at the
 * comparison points, physics. It must NOT carry:
 *
 *   commentary-formal-status   formalisation bookkeeping: "sorry-free",
 *       "axiom-free", "#print axioms", "not formalised", "the Lean backing
 *       does not carry it", "self-assuming projection", "absent from
 *       Mathlib", "honest conjecture class". Naming the Lean declaration
 *       that states a result is fine; grading the Lean is not.
 *
 *   commentary-corpus-history  the corpus narrating its own past: "earlier
 *       statements of this definition wrote …", "an earlier formulation
 *       derived …", "previously stated", "was corrected", "retracted",
 *       "superseded by", "the old wording".
 *
 *   commentary-repo-ref        repository furniture in prose: bean IDs
 *       (`qou-xxxx`), `computations/…`, `docs/audits/…`,
 *       `scripts/…`, a backticked `lean/QOU/….lean` path, PR numbers.
 *       (A markdown LINK to a Lean declaration is not flagged — the
 *       visible text is a declaration name.)
 *
 *   commentary-witness-ref     (ADVISORY) a `*.witness.json` pointer —
 *       provenance or bookkeeping, agent decides.
 *
 *   commentary-provenance      figure-provenance stories: "measured on
 *       2026-…", "re-measured", "at the proton pin", "precision gate",
 *       "stale witness".
 *
 *   commentary-agent           agent / session speech: "this session",
 *       "an agent", "the agent", "subagent", "we tried".
 *
 *   commentary-open-status     work-status speech about an open item
 *       ("remains open", "not discharged here", "pending … infrastructure",
 *       "is not claimed here"). EXCEPTION (owner ruling 2026-10-11): an open
 *       conjecture may carry ONE brief scholarly status/routes remark. So in
 *       a `conjecture` block, or a block whose `interprets`/`uses` names a
 *       `conj:` label, up to BRIEF_STATUS_MAX such sentences pass; beyond
 *       that the block fails. Outside a conjecture context every hit fails.
 *
 *   commentary-derivation-status   (ADVISORY) wording that reports how far a
 *       derivation has got: "pending a re-derivation", "on
 *       hold", "near-match", "this closes the gap", "would prove the …",
 *       "production level", "secondary diagnostic". The agent decides between
 *       a genuine open problem, which should name what is missing, and a
 *       progress report, which belongs in a bean. Not reported in a
 *       conjecture context. "deferred via sorry" always fails.
 *
 * Why this exists: the platform's voice checkers (`voice-author-notes-
 * pollution`, `voice-time-stamped-notes`, `voice-agent-speak`) key on
 * banners, PR#/commit refs, ISO dates and model NAMES. None of them sees
 * the forms above, and `voice-author-notes-pollution` P4 explicitly EXEMPTS
 * "measured … <date>". Measured on chapters 1–2 (2026-10-11): those
 * checkers flagged 0 of the passages this audit finds.
 *
 * Not covered here: prose about the Lean formalisation, backticked Lean or
 * repository identifiers, first/second person, and reading-order
 * anachronisms. Those are the four leak classes of epic `qou-d4kh` and live
 * in `voice-leak-audit.ts` (the exemption above for naming a Lean
 * declaration is the reason they needed a separate audit).
 *
 * High-recall / agent-confirmed: a hit is a candidate, not a verdict.
 * Fenced code, inline math and the link-target half of markdown links are
 * stripped before matching.
 *
 *   bun run folio/pipeline/paper-commentary-audit.ts [root ...] [--json] [--quiet]
 *
 * Exit 1 if any block has a non-advisory hit, else 0.
 */
import { existsSync, readFileSync, readdirSync, statSync } from "node:fs";
import { join, relative, resolve } from "node:path";

export const BRIEF_STATUS_MAX = 3;
/** Public-release / author-meta front-matter chapters exempt from commentary scan. */
export const FENCED_CHAPTERS = new Set(["authors-note"]);

export interface CommentaryHit {
  criterion: string;
  line: number;
  text: string;
  /** advisory hits are reported but do not fail the block */
  advisory?: boolean;
}

const RULES: { criterion: string; re: RegExp }[] = [
  {
    criterion: "commentary-formal-status",
    re: /\bsorry[- ]free\b|\baxiom[- ]free\b|#print\s+axioms|\bnot\s+(?:yet\s+)?formali[sz]ed\b|\bLean\s+(?:backing|carrier|sibling|file)\b[^.]{0,80}\b(?:does\s+not|doesn't|cannot)\b|\bself-assuming\s+projection\b|\babsent\s+from\s+Mathlib\b|\bhonest\s+conjecture\b|\bpreviously\s+proved\b/i,
  },
  {
    criterion: "commentary-corpus-history",
    re: /\bearlier\s+(?:statements?|formulations?|versions?|drafts?|wording)\b|\b(?:improving\s+on|replacing|compared\s+with)\s+an\s+earlier\s+(?:[\w-]+\s+){0,4}(?:chain|model|ansatz|calculation|treatment|pass|attempt|sweep|table|formulation|version|draft|approximation|prototype)\b(?!\s+(?:of|by|in|due\s+to)\b)|\bin\s+an\s+earlier\s+(?:one-dimensional\s+|two-dimensional\s+)?(?:chain|model|ansatz|calculation|treatment|pass|attempt|sweep|table|approximation|prototype)\b(?!\s+(?:of|by|in|due\s+to)\b)|\bthe\s+older\s+(?:muon\s+)?relation\b|\b(?:deprecated|superseded)\s+(?:model|chain|ansatz|formula|wrapper|pin|prototype)\b|\bpreviously\s+(?:stated|written|read|said|claimed|recorded)\b|\b(?:was|were|is)\s+(?:since\s+)?(?:corrected|retracted)\b|\bretraction(?=\s*[.;]|\s+(?:notice|of\s+(?:the|this|that|an?|its)\s+(?:claim|result|statement|value|proof|reading)))|\bsuperseded\s+(?:by|wording|value)\b|\bold\s+wording\b|\bthis\s+(?:block|paragraph|definition)\s+(?:used\s+to|previously|once)\b/i,
  },
  {
    criterion: "commentary-repo-ref",
    re: /\bqou-[a-z0-9]{4}\b|`?\bcomputations\/|\bdocs\/(?:audits|coordination)\/|`scripts\/|`(?:\.\.\/)*lean\/QOU\/[^`]*\.lean`|\bPR\s*#\s*\d{3,}|\bbeans?\s+`|\bbean\s+[a-z0-9]{4}\b/i,
  },
  {
    criterion: "commentary-provenance",
    re: /\b(?:re-)?measured\s+(?:on|at|in)\s+20\d{2}\b|\bre-measured\b|\bprecision[- ]gate|\bstale\s+(?:witness|figure|value)\b|\bat\s+the\s+(?:proton|muon)\s+pin\b/i,
  },
  {
    criterion: "commentary-agent",
    re: /\bthis\s+session\b|\b(?:an|the)\s+agent\b|\bsub-?agents?\b|\bwe\s+tried\b|\bagent[- ]authored\b/i,
  },
];

/**
 * A pointer to a witness file is ADVISORY: the platform's
 * `voice-probe-narrative` deliberately treats a witnessed-value citation as
 * legitimate provenance, indistinguishable by regex from probe bookkeeping.
 * The agent decides whether the pointer is provenance or a story about it.
 */
const WITNESS_REF_RE = /\b[\w-]+\.witness\.json\b|\bwitness-json\b/i;

const OPEN_STATUS_RE =
  /\bremains?\s+(?:genuinely\s+)?open\b|\bnot\s+discharged\s+here\b|\bpending\s+[\w-]+(?:\s+[\w-]+)?\s+infrastructure\b|\bis\s+not\s+claimed\s+here\b|\bremains?\s+to\s+be\s+(?:proved|shown|discharged)\b|\bopen\s+problem\b/i;

/**
 * Derivation-progress wording (bean `qou-ss52`). A regex cannot tell a genuine
 * open problem from a progress report, so a hit is ADVISORY. "Pending" counts
 * only before the work that is awaited ("pending a re-derivation"). The plain
 * predicate "is pending" is the paper's agreed word for an unproved statement
 * (owner ruling 2026-12-20), so it is not reported. "Closes" counts only with a gap or a derivation as its
 * object: a partial trace that closes a strand is mathematics.
 */
const DERIVATION_STATUS_RE =
  /\bpending\s+(?:an?|the|its|their|re-?derivation|derivation|proof|confirmation)\b|\b(?:remains?|is|are|held)\s+(?:\*\*)?on\s+hold\b|\bnear[- ]match(?:es)?\b|\b(?:this|which|that)\s+(?:[\w-]+\s+)?closes\s+(?:the|a|this|that)\s+(?:[\w-]+\s+){0,2}(?:gap|derivation|loophole|step|question|programme|program)\b|\bwould\s+(?:[\w-]+ly\s+)?prove\s+(?:the|this|that)\b|\bproduction[- ]level\b|\bsecondary\s+diagnostic\b/i;

const SORRY_DEFERRAL_RE = /\bdeferred\s+(?:via|by|with)\s+`?sorry\b/i;

/** Strip fenced code, math, inline code that is NOT a path, link targets. */
function cleanLines(src: string): string[] {
  const out: string[] = [];
  let inFence = false;
  for (const raw of src.split("\n")) {
    if (/^```/.test(raw.trim())) {
      inFence = !inFence;
      out.push("");
      continue;
    }
    if (inFence) {
      out.push("");
      continue;
    }
    out.push(
      raw
        .replace(/\$\$[^$]*\$\$/g, " ")
        .replace(/\$[^$]*\$/g, " ")
        .replace(/\]\([^)]*\)/g, "]"),
    );
  }
  return out;
}

export interface BlockCtx {
  /** block kind from the .ts manifest, if known */
  kind?: string;
  /** true when the block interprets / uses a `conj:` label */
  conjectureContext?: boolean;
}

export function scanCommentary(src: string, ctx: BlockCtx = {}): CommentaryHit[] {
  const lines = cleanLines(src);
  const hits: CommentaryHit[] = [];
  const openHits: CommentaryHit[] = [];
  const inConj = ctx.kind === "conjecture" || ctx.conjectureContext === true;
  lines.forEach((l, i) => {
    for (const { criterion, re } of RULES) {
      const m = l.match(re);
      if (m) hits.push({ criterion, line: i + 1, text: m[0] });
    }
    const w = l.match(WITNESS_REF_RE);
    if (w) hits.push({ criterion: "commentary-witness-ref", line: i + 1, text: w[0], advisory: true });
    const deferral = l.match(SORRY_DEFERRAL_RE);
    if (deferral) hits.push({ criterion: "commentary-derivation-status", line: i + 1, text: deferral[0] });
    // count sentences, not lines, for the brief-status allowance
    for (const sentence of l.split(/(?<=[.;])\s+/)) {
      const m = sentence.match(OPEN_STATUS_RE);
      if (m) openHits.push({ criterion: "commentary-open-status", line: i + 1, text: m[0] });
      const d = inConj ? null : sentence.match(DERIVATION_STATUS_RE);
      if (d) hits.push({ criterion: "commentary-derivation-status", line: i + 1, text: d[0], advisory: true });
    }
  });
  // Brief status: up to BRIEF_STATUS_MAX open-status sentences are an allowed
  // scholarly status/routes remark in a conjecture context, and an ADVISORY
  // (agent-confirmed) candidate elsewhere, since a one-clause scope statement
  // ("… remains open") is ordinary mathematics. Beyond the cap it fails.
  if (openHits.length > BRIEF_STATUS_MAX) hits.push(...openHits);
  else if (!inConj) hits.push(...openHits.map((h) => ({ ...h, advisory: true })));
  return hits;
}

function blockCtx(mdPath: string): BlockCtx {
  const tsPath = mdPath.replace(/\.md$/, ".ts");
  if (!existsSync(tsPath)) return {};
  const ts = readFileSync(tsPath, "utf8");
  const kind = ts.match(/\bkind:\s*"([a-z]+)"/)?.[1] ??
    ts.match(/export default\s+([a-z]+)\s*\(/)?.[1];
  const interp = ts.match(/interprets:\s*"([^"]+)"/)?.[1] ?? "";
  const label = ts.match(/label:\s*"([^"]+)"/)?.[1] ?? "";
  return {
    kind,
    conjectureContext: interp.startsWith("conj:") || label.startsWith("conj:"),
  };
}

export function walk(p: string, out: string[]) {
  if (statSync(p).isDirectory()) {
    const base = p.split("/").filter(Boolean).pop() ?? "";
    if (FENCED_CHAPTERS.has(base)) return;
    for (const e of readdirSync(p)) {
      if (e === "lean" || e.startsWith(".") || FENCED_CHAPTERS.has(e)) continue;
      walk(join(p, e), out);
    }
  } else if (p.endsWith(".md")) {
    if (!p.split("/").some((seg) => FENCED_CHAPTERS.has(seg))) out.push(p);
  }
}

if (import.meta.main) {
  const args = process.argv.slice(2);
  const json = args.includes("--json");
  const quiet = args.includes("--quiet");
  const roots = args.filter((a) => !a.startsWith("--"));
  if (roots.length === 0) roots.push("folio/quantum-observable-universe");
  const files: string[] = [];
  for (const r of roots) walk(resolve(r), files);
  const report: { file: string; hits: CommentaryHit[] }[] = [];
  let failing = 0;
  for (const f of files) {
    const hits = scanCommentary(readFileSync(f, "utf8"), blockCtx(f));
    if (hits.some((h) => !h.advisory)) failing++;
    if (hits.length) report.push({ file: relative(process.cwd(), f), hits });
  }
  if (json) {
    console.log(JSON.stringify({ scanned: files.length, failing, report }, null, 2));
  } else {
    if (!quiet)
      for (const r of report)
        for (const h of r.hits) console.log(`${r.file}:${h.line}  [${h.criterion}${h.advisory ? " (advisory)" : ""}]  ${h.text}`);
    console.log(`paper-commentary-audit: ${failing} of ${files.length} block(s) fail; ${report.length - failing} advisory-only`);
  }
  process.exit(failing ? 1 : 0);
}
