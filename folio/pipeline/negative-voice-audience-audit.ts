#!/usr/bin/env bun
/**
 * Negative-Voice, Agent-Audit-Update Warning, Subject-Matter Audience, &
 * Empirical-Reference QA Audit across ALL narrative content blocks in `folio/`.
 *
 * Enforces the four KG review requirements (`Bean qou-nvqa`):
 *
 * 1. `voice-no-internal-discussion` (`fail`, critical):
 *    Narrative `.md` prose and `.ts` `title` fields must speak strictly in the
 *    author's voice to the reader and must NEVER contain:
 *      - agent-to-author internal discussions ("per owner ruling", "the author
 *        chose/ruled/decided", "as requested in the prompt", …);
 *      - agent-to-editor / reviewer discussions ("for the editor", "moved out
 *        of chapter", "editorial pass/split/cleanup", "QA sweep/sidecar/gate",
 *        "voice-leak audit", "detangler pass", …);
 *      - agent-to-coder / implementer discussions outside declared
 *        `software-engineer` / `code-by-design` appendices ("for the coder",
 *        "producer script", "in the test suite", "unit/regression tests pass",
 *        "CI gate/pipeline", "JSON sidecar", "float64", "mp.dps", …).
 *
 * 2. `voice-agent-audit-update` (`warn`, minor):
 *    Warns whenever narrative prose narrates agent audit updates ("updated
 *    after the audit", "audit pass/sweep/update", "post-audit", "re-audited",
 *    "verified against the witness", "reconciled against the script", …).
 *
 * 3. `voice-subject-audience` (`fail`, major):
 *    Resolves each block's subject-matter `audience` (`Paper -> Chapter ->
 *    Section -> Block`, e.g. `mathematician`, `physicist`,
 *    `digital-health-technician`, `scientific-visualization-user`,
 *    `software-engineer`) and verifies that the prose stays in the author's
 *    voice and conforms to that audience's domain register.
 *
 * 4. `empirical-reference-consistent` (`fail`, major):
 *    Verifies that any canonical empirical paper reference
 *    `{{ <instance>.library.<bib-slug>.empirical.<slug> }}` in narrative prose
 *    is backed by a matching bibliographic citation (`\cite{<bib-slug>}` or
 *    the block's `cites[]` array).
 *
 * Usage:
 *   bun folio/pipeline/negative-voice-audience-audit.ts [root ...] [--json] [--quiet] [--fail-on-warn]
 */
import { existsSync, readdirSync, readFileSync, statSync } from "node:fs";
import { basename, join, relative, resolve } from "node:path";
import {
  SUBJECT_AUDIENCE_CONTRACTS,
  resolveBlockSubjectAudience,
} from "../schema/subject-audiences";

export interface NarrativeQaHit {
  criterion:
    | "voice-no-internal-discussion"
    | "voice-agent-audit-update"
    | "voice-subject-audience"
    | "empirical-reference-consistent";
  sub: string;
  severity: "critical" | "major" | "minor";
  result: "fail" | "warn";
  line: number;
  text: string;
  audience: string[];
}

export const EXEMPT_CHAPTER_DIRS = new Set(["authors-note"]);
export const CODE_BY_DESIGN_DIRS = new Set([
  "appendix-mass-binding-algorithms",
  "appendix-formalisation-notes",
]);

export const DEFAULT_NARRATIVE_ROOTS = [
  "folio/quantum-observable-universe",
  "folio/speculative-open-problems",
  "folio/unital-groebner-bases",
  "folio/leitner2005-formal-groups",
  "folio/fred2005-formal-groups",
  "folio/visualizer",
];

const AGENT_TO_AUTHOR_RE =
  /\b(?:owner\s+(?:ruling|directive|instruction|decision|relaxation)|author(?:'s)?\s+(?:ruling|directive|decision|instruction)|the\s+author\s+(?:chose|ruled|decided|requested|instructed|prefers)|per\s+(?:the\s+)?(?:owner|author|user\s+prompt|user\s+request)|as\s+requested\s+by\s+the\s+(?:author|user|owner)|left\s+(?:for|to)\s+the\s+author\s+to\s+decide|ask(?:ing)?\s+the\s+author\s+whether|(?:electron|minimal-level|multiplicative-family)\s+ruling|ruling\s+(?:below|above|forces)|under\s+(?:this|the)\s+ruling|(?:is|are)\s+not\s+ruled(?!\s+out)|the\s+ruled\s+(?:electron|nucleon|muon|tau|hadron|word)|(?:G\d+|structural)\s+directive(?:'s)?|backup\s+(?:trefoil-electron\s+)?(?:model|tower))\b/i;

const AGENT_TO_EDITOR_RE =
  /(?:^\s*\*\*Status:\s+[^*]+\*\*|\b(?:for\s+the\s+(?:editor|reviewer|adjudicator)|editorial\s+(?:pass|split|cleanup|triage|sweep|fix)|moved\s+(?:out\s+of|here\s+from)\s+(?:chapter|section)\b|split\s+(?:out\s+)?from\s+(?:block|the\s+earlier\s+block)\b|(?:promoted|demoted)\s+(?:from|to)\s+(?:a\s+)?(?:remark|conjecture|proposition|theorem|lemma)\b|demoted\s+statement|(?:earlier|previous)\s+(?:drafts?|versions?|revisions?|statements?|formulations?|wording|records?)|(?:improving\s+on|replacing|compared\s+with)\s+an\s+earlier\s+(?:[\w-]+\s+){0,4}(?:chain|model|ansatz|calculation|treatment|pass|attempt|sweep|table|approximation|prototype)\b(?!\s+(?:of|by|in|due\s+to)\b)|in\s+an\s+earlier\s+(?:one-dimensional\s+|two-dimensional\s+)?(?:chain|model|ansatz|calculation|treatment|pass|attempt|sweep|table|approximation|prototype)\b(?!\s+(?:of|by|in|due\s+to)\b)|the\s+older\s+(?:muon\s+)?relation\b|(?:deprecated|superseded)\s+(?:model|chain|ansatz|formula|wrapper|pin|prototype)\b|no\s+tier\s+is\s+changed\s+by\s+this\s+edit|fails\s+the\s+render\s+gate|grepping\s+for|topic\s+grep|options\s+that\s+were\s+considered\s+and\s+not\s+taken|left\s+as\s+a\s+one-token\s+fix|both\s+are\s+migrated|(?:followed|contradicted)\s+by\s+\w+\s*(?:content\s+)?blocks?|\bQA\s+(?:sweep|sidecar|gate|checkers?)\b|\bvoice[- ](?:leak|audit)\b|\breviewer\s+entry\s+on\s+the\s+sidecar\b|\bdetangler\s+(?:pass|sweep|audit|gate)\b))/i;

const AGENT_TO_CODER_RE =
  /\b(?:for\s+the\s+(?:coder|implementer|developer)|producer\s+script|Python\s+compute\s+scripts?|in\s+the\s+test\s+suite|(?:unit|regression)\s+tests?\s+(?:pass|fail|check|cover)|CI\s+(?:gate|pipeline|workflow|runner)|type-?check(?:er|ing)?\s+(?:passes|fails)|JSON\s+sidecars?|\bfloat64\b|\bmp\.dps\b|unregenerated|hard-coded|not\s+wired|formal\s+module\s+backing\s+this\s+label|classifier(?:'s)?\s+regex|Lean\s+build|(?:we|I)\s+(?:refactored|hardcoded|wired\s+up)|CLI\s+flags?\b)/i;

const AGENT_TO_CODER_RAW_PATH_RE =
  /(?:schemas\/[\w/-]+\.ts|computations\/[\w./-]+\.witness\.json|generated\s+by\s+`?[\w-]+\.py`?)/i;

const AGENT_AUDIT_UPDATE_RE =
  /(?:^\s*##+\s+Witness\s+scope\b|\b(?:updated\s+(?:after|following|per)\s+(?:the\s+)?audit|audit\s+(?:update|pass|sweep|confirmed|verified)|post-audit|re-audited|verified\s+against\s+(?:the\s+)?(?:witness|producer\s+script)|reconciled\s+(?:with|against)\s+(?:the\s+)?(?:witness|script|audit)|checked\s+against\s+the\s+script|per\s+(?:the\s+)?20\d{2}[-/]\d{2}(?:[-/]\d{2})?\s+audit|measured\s+in\s+exact\s+arithmetic\s+at\s+\d+\s+digits\s*\(\d+\/\d+\s+checks\)|measured\*?\*?\s*\(\d+\s+occurrences\s+across\s+the\s+text\)|a\s+re-measurement\s+should\s+count|corpus\s+claims\s+have\s+been\s+caught|measured\s+rather\s+than\s+inferred)\b)/i;

const NON_AUTHOR_VOICE_RE =
  /\b(?:our\s+(?:script|pipeline|CI|repo|codebase|test\s+suite)|(?:the|an)\s+(?:assistant|coder|implementer|reviewer|editor)\s+(?:verified|checked|wrote|confirmed|noted)|we\s+(?:ran|executed)\s+the\s+(?:script|pipeline|audit|sweep))\b/i;

const SECOND_PERSON_IMPERATIVE_RE =
  /\b(?:you\s+(?:can|should|must|will|need\s+to)|your\s+(?:browser|terminal|workspace|checkout))\b/i;

const EMPIRICAL_ADDR_RE =
  /\{\{\s*([A-Za-z0-9_-]+)\.library\.([A-Za-z0-9._-]+)\.empirical\.([a-z0-9-]+)(?:\.(?:value|unit|uncertainty))?(?:\s*\|[^}]*)?\s*\}\}/g;

function stripProseLine(raw: string): string {
  return raw
    .replace(/\$\$[^$\n]*\$\$/g, " ")
    .replace(/\$[^$\n]*\$/g, " ")
    .replace(/`[^`\n]+`/g, " ")
    .replace(/\]\([^)\n]*\)/g, "]")
    .replace(/<[^>\s]+>/g, " ")
    .replace(/\{#[^}]*\}/g, " ");
}

function hasVoiceException(tsSrc: string): boolean {
  return /\btags\s*:\s*\[[^\]]*?"non-scholarly-voice-exception"/.test(tsSrc);
}

function extractCitesFromTs(tsSrc: string): string[] {
  const m = /\bcites\s*:\s*\[([^\]]*)\]/.exec(tsSrc);
  if (!m) return [];
  const out: string[] = [];
  for (const sm of m[1]!.matchAll(/["']([^"']+)["']/g)) {
    if (sm[1]!.trim()) out.push(sm[1]!.trim());
  }
  return out;
}

export function scanNarrativeBlock(
  mdPath: string,
  opts?: { audienceOverride?: string[] },
): NarrativeQaHit[] {
  const norm = mdPath.replace(/\\/g, "/");
  if (norm.split("/").some((seg) => EXEMPT_CHAPTER_DIRS.has(seg))) return [];
  if (!existsSync(mdPath)) return [];

  const tsPath = mdPath.replace(/\.md$/, ".ts");
  const tsSrc = existsSync(tsPath) ? readFileSync(tsPath, "utf8") : "";
  if (tsSrc && hasVoiceException(tsSrc)) return [];

  const audience = opts?.audienceOverride ?? resolveBlockSubjectAudience(mdPath);
  const allowCode =
    norm.split("/").some((seg) => CODE_BY_DESIGN_DIRS.has(seg)) ||
    audience.some((a) => SUBJECT_AUDIENCE_CONTRACTS[a]?.allowCodeMechanics === true);
  const allowSecondPerson =
    audience.length > 0 &&
    audience.every((a) => SUBJECT_AUDIENCE_CONTRACTS[a]?.allowSecondPerson === true);

  const mdSrc = readFileSync(mdPath, "utf8");
  const lines = mdSrc.split("\n");
  const hits: NarrativeQaHit[] = [];

  // Build cited-keys set for empirical-reference consistency check
  const citedKeys = new Set<string>(extractCitesFromTs(tsSrc));
  for (const cm of mdSrc.matchAll(/\\cite(?:\[[^\]]*\])?\{([^}]+)\}/g)) {
    for (const k of cm[1]!.split(",")) if (k.trim()) citedKeys.add(k.trim());
  }
  for (const bm of mdSrc.matchAll(/\[@?([A-Za-z0-9][A-Za-z0-9._:+-]*)\]/g)) {
    citedKeys.add(bm[1]!);
  }

  let inFence = false;
  for (let i = 0; i < lines.length; i++) {
    const raw = lines[i]!;
    if (/^\s*(?:```|~~~)/.test(raw)) {
      inFence = !inFence;
      continue;
    }
    if (inFence) continue;
    const lineNo = i + 1;
    const clean = stripProseLine(raw);
    const unquoted = clean.replace(/"[^"\n]*"|“[^”\n]*”/g, " ");

    const mAuthor = clean.match(AGENT_TO_AUTHOR_RE);
    if (mAuthor) {
      hits.push({
        criterion: "voice-no-internal-discussion",
        sub: "agent-to-author",
        severity: "critical",
        result: "fail",
        line: lineNo,
        text: mAuthor[0],
        audience,
      });
    }
    const mEditor = clean.match(AGENT_TO_EDITOR_RE);
    if (mEditor) {
      hits.push({
        criterion: "voice-no-internal-discussion",
        sub: "agent-to-editor",
        severity: "critical",
        result: "fail",
        line: lineNo,
        text: mEditor[0],
        audience,
      });
    }
    if (!allowCode) {
      const rawNoMath = raw.replace(/\$\$[^$\n]*\$\$/g, " ").replace(/\$[^$\n]*\$/g, " ");
      const mCoder = clean.match(AGENT_TO_CODER_RE) ?? rawNoMath.match(AGENT_TO_CODER_RAW_PATH_RE);
      if (mCoder) {
        hits.push({
          criterion: "voice-no-internal-discussion",
          sub: "agent-to-coder",
          severity: "critical",
          result: "fail",
          line: lineNo,
          text: mCoder[0],
          audience,
        });
      }
    }

    const mAudit = clean.match(AGENT_AUDIT_UPDATE_RE);
    if (mAudit) {
      hits.push({
        criterion: "voice-agent-audit-update",
        sub: "audit-update-in-prose",
        severity: "minor",
        result: "warn",
        line: lineNo,
        text: mAudit[0],
        audience,
      });
    }

    const isCriticalEditionErratum =
      norm.split("/").includes("errata") || /^\s*>\s*\*\*Erratum\b/i.test(raw);
    if (!allowCode) {
      const mNonAuthor = unquoted.match(NON_AUTHOR_VOICE_RE);
      if (
        mNonAuthor &&
        !(isCriticalEditionErratum && /\b(?:the|an)\s+editor\b/i.test(mNonAuthor[0]))
      ) {
        hits.push({
          criterion: "voice-subject-audience",
          sub: "non-author-voice",
          severity: "major",
          result: "fail",
          line: lineNo,
          text: mNonAuthor[0],
          audience,
        });
      }
    }
    if (!allowSecondPerson) {
      const mSecond = unquoted.match(SECOND_PERSON_IMPERATIVE_RE);
      if (mSecond) {
        hits.push({
          criterion: "voice-subject-audience",
          sub: `second-person-for-${audience.join("+")}`,
          severity: "major",
          result: "fail",
          line: lineNo,
          text: mSecond[0],
          audience,
        });
      }
    }
    for (const aud of audience) {
      const contract = SUBJECT_AUDIENCE_CONTRACTS[aud];
      const mReg = contract?.disallowedRegisterRe ? unquoted.match(contract.disallowedRegisterRe) : null;
      if (mReg) {
        hits.push({
          criterion: "voice-subject-audience",
          sub: `register-mismatch-${aud}`,
          severity: "major",
          result: "fail",
          line: lineNo,
          text: mReg[0],
          audience,
        });
        break;
      }
    }

    for (const em of raw.matchAll(EMPIRICAL_ADDR_RE)) {
      const bibSlug = em[2]!;
      if (!citedKeys.has(bibSlug)) {
        hits.push({
          criterion: "empirical-reference-consistent",
          sub: "uncited-empirical-overlay",
          severity: "major",
          result: "fail",
          line: lineNo,
          text: `${em[0]} (missing citation to ${bibSlug})`,
          audience,
        });
      }
    }
  }

  if (tsSrc) {
    const titleMatch = /\btitle\s*:\s*"([^"]+)"/.exec(tsSrc);
    if (titleMatch) {
      const t = titleMatch[1]!;
      if (AGENT_TO_AUTHOR_RE.test(t) || AGENT_TO_EDITOR_RE.test(t) || (!allowCode && AGENT_TO_CODER_RE.test(t))) {
        hits.push({
          criterion: "voice-no-internal-discussion",
          sub: "title-internal-discussion",
          severity: "critical",
          result: "fail",
          line: 1,
          text: t,
          audience,
        });
      }
    }
  }

  return hits;
}

export function walkNarrativeMarkdowns(root: string, out: string[]): void {
  if (!existsSync(root)) return;
  const st = statSync(root);
  if (st.isDirectory()) {
    const base = root.split("/").filter(Boolean).pop() ?? "";
    if (base === "lean" || base === "node_modules" || base.startsWith(".") || EXEMPT_CHAPTER_DIRS.has(base)) {
      return;
    }
    for (const entry of readdirSync(root).sort()) {
      if (entry === "README.md") continue;
      walkNarrativeMarkdowns(join(root, entry), out);
    }
  } else if (root.endsWith(".md") && basename(root) !== "README.md") {
    if (!root.split("/").some((seg) => EXEMPT_CHAPTER_DIRS.has(seg))) {
      out.push(root);
    }
  }
}

if (import.meta.main) {
  const args = process.argv.slice(2);
  const json = args.includes("--json");
  const quiet = args.includes("--quiet");
  const failOnWarn = args.includes("--fail-on-warn");
  const roots = args.filter((a) => !a.startsWith("--"));
  const effectiveRoots = roots.length > 0 ? roots : DEFAULT_NARRATIVE_ROOTS;

  const files: string[] = [];
  for (const r of effectiveRoots) walkNarrativeMarkdowns(resolve(r), files);

  const report: { file: string; audience: string[]; hits: NarrativeQaHit[] }[] = [];
  let failingBlocks = 0;
  let warningBlocks = 0;
  const audienceCounts: Record<string, number> = {};

  for (const f of files) {
    const aud = resolveBlockSubjectAudience(f);
    const audKey = aud.join("+");
    audienceCounts[audKey] = (audienceCounts[audKey] ?? 0) + 1;
    const hits = scanNarrativeBlock(f, { audienceOverride: aud });
    if (hits.length > 0) {
      if (hits.some((h) => h.result === "fail")) failingBlocks++;
      else warningBlocks++;
      report.push({ file: relative(process.cwd(), f), audience: aud, hits });
    }
  }

  if (json) {
    console.log(
      JSON.stringify(
        { scanned: files.length, failingBlocks, warningBlocks, audienceCounts, report },
        null,
        2,
      ),
    );
  } else {
    if (!quiet) {
      for (const r of report) {
        for (const h of r.hits) {
          console.log(
            `${r.file}:${h.line}  [${h.criterion}:${h.sub} (${h.result}, audience=${r.audience.join("+")})]  ${h.text}`,
          );
        }
      }
    }
    console.log(
      `negative-voice-audience-audit: scanned ${files.length} narrative block(s) across ${Object.keys(audienceCounts).length} audience profile(s); ${failingBlocks} fail, ${warningBlocks} warn-only`,
    );
  }

  process.exit(failingBlocks > 0 || (failOnWarn && warningBlocks > 0) ? 1 : 0);
}
