#!/usr/bin/env bun
/**
 * Voice-leak audit — the four leak classes of epic `qou-d4kh` (bean V1
 * `qou-9aar`) that `paper-commentary-audit.ts` and the platform voice
 * checkers do not see.
 *
 *   leak-lean-prose (L1)     prose that talks about the formalisation:
 *       "Lean", "Lean sibling/carrier/structure", "Mathlib", "proved
 *       formally", "formalised in", "discharges the axiom", a `## Lean …`
 *       heading. Backticked spans are removed first (those are L2).
 *
 *   leak-lean-ident (L2)     a backticked code span in prose that is a Lean
 *       or repository identifier. Sub-kinds: `fqn` (`QOU.…`, `Mathlib.…`),
 *       `lean-file` (`Foo.lean`), `repo-file` (`.py/.ts/.json`),
 *       `block-id` (`def:foo`), `decl-name` (snake_case or camelCase
 *       declaration-shaped names), `typeclass` (`CommRing`, `IsQGeneric`,
 *       `HochschildZero R A`, `[Add H]`). The platform checker strips every
 *       backtick span before scanning (`qa-checkers-voice.ts`
 *       `stripInlineCode`), so none of these were ever examined.
 *
 *   leak-person (L3)         first/second person: we, our, us, let's,
 *       let us, you, your. "I" is NOT matched (Part I, Type I, …).
 *
 *   leak-reading-order (L4)  (L4a) a `q`-dependent token (`$q$`, `[n]_q`,
 *       `\Phi_d`, `SU_q`, Hecke, "archimedean wall") in a block read before
 *       the first block of `sec:aether-parameter`, where `q` is
 *       introduced. An `outro-*` block may name what the next chapter
 *       introduces;
 *       (L4b) a `](#label)` link to a block later in reading order.
 *       Links to back matter, to the block's own table sibling, and links
 *       inside a "conditional on" banner (owner ruling 2026-11-21) are not
 *       counted; nor (owner, 2026-12-14 jargon audit, default 2) a
 *       statement's link to the remark/proof/example right after it and its
 *       own proof, a link to its own `tbl:` data tables (`uses`), or any
 *       link from an introduction (`introduction(...)`, `position: "opening"`
 *       or a `*-intro` / `intro-*` name) that opens its section. Also (owner
 *       card 2026-12-14 23:42Z): a section intro named after its section that
 *       follows only the chapter's opening intro(s); an `ssec:` subsection's
 *       opening intro linking within that subsection; and a figure/table/
 *       simulator linking its own sibling display.
 *       Both fail in EVERY chapter (owner ruling 2026-11-20: "All the
 *       chapters should be strict"), except the introduction, which
 *       previews the paper (PREVIEW_CHAPTERS, same ruling). This
 *       replaces the earlier scoping, in which L4a failed only in Chapter 1
 *       and L4b only in Chapters 1-2, and were advisory elsewhere.
 *
 *   leak-convention-c (L5)   excised internal project/repo jargon in
 *       external-reader monograph prose (owner rulings 2026-11-24 `qou-xu3c`
 *       and 2026-12-17 Directive #79): "Convention A..D" / "Convention-D",
 *       `z_A..D` / `\tau_A..D` (preserving lowercase `$z_c$`), `CAL-1..4`
 *       (replaced by `$(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$`),
 *       prefix `\triangleright_X` / `\triangleleft_X` (replaced by
 *       `\mathrm{act}_X`), `"whiskering"` prose, `scope (a)/(b)`,
 *       `Stage T0..T5`, `anti-fit` / `anti-laundering`, and internal
 *       audit/meta-drafting wording (`L5:audit-meta`: `audit` prose,
 *       `unwanted terms`, `ledger`, `transparent accounting`,
 *       `honest obstruction`/`honest gap`, `Wave N`, `Mission N`, `Pillar N`,
 *       `Target N`, `Arm A/N`, `Cluster N`, `PR #N`, `bean qou-...`,
 *       `fake retirement`, `quarantine`, `ratchet`, `strangler`, `scorecard`,
 *       `worktree`). `authors-note` (`FENCED_CHAPTERS`) and `CODE_BY_DESIGN`
 *       chapters are exempt.
 *
 * High-recall / agent-confirmed: a hit is a candidate. Fenced code is
 * skipped everywhere; inline math is removed for L1-L3 and L5:audit-meta
 * (L4a and math-bearing L5 rules read math).
 *
 *   bun run folio/pipeline/voice-leak-audit.ts [--json] [--quiet] [--class L1,L2,L3,L4,L5] [paperDir ...]
 *
 * When no `paperDir` is given, all present `folio/meqou-*` volumes (plus
 * legacy `folio/quantum-observable-universe` if its manifest exists) are scanned.
 *
 * Exit 1 if any non-advisory hit, else 0.
 */
import { existsSync, readFileSync } from "node:fs";
import { join, relative } from "node:path";

export type LeakClass = "L1" | "L2" | "L3" | "L4" | "L5";
export interface LeakHit {
  cls: LeakClass;
  criterion: string;
  sub: string;
  line: number;
  text: string;
  advisory?: boolean;
}

/** Canonical 5-volume MEQOU reading order after the 2026-12-29 volume split. */
export const DEFAULT_PAPER_DIRS = [
  "folio/meqou-foundations",
  "folio/meqou-geometry-and-mass",
  "folio/meqou-standard-model",
  "folio/meqou-empirics",
  "folio/meqou-annexes",
] as const;

/** Legacy single-paper path retained for backwards compatibility when present. */
export const LEGACY_PAPER_DIR = "folio/quantum-observable-universe";

/** Return all volume directories whose `<dir>/<basename>.ts` manifest exists. */
export function discoverPaperDirs(cwd = process.cwd()): string[] {
  const candidates: string[] = [...DEFAULT_PAPER_DIRS, LEGACY_PAPER_DIR];
  return candidates.filter((dir) => {
    const name = dir.split("/").filter(Boolean).pop()!;
    return existsSync(join(cwd, dir, `${name}.ts`));
  });
}

export const Q_INTRO_SECTION = "sec:aether-parameter";
/** Back matter a forward link may always point to. */
export const BACK_MATTER = new Set(["glossary", "notation", "index-of-definitions"]);
/** Chapters that preview what follows, exempt from L4 (owner ruling 2026-11-20: exempt the introduction). */
export const PREVIEW_CHAPTERS = new Set(["introduction"]);
/**
 * Owner rulings 2026-11-20 (second [W14 ask] on #8526, answers 1b / 2a / 3a):
 * - CODE_BY_DESIGN: chapters whose subject IS the formalisation or the code.
 *   `appendix-mass-binding-algorithms` is the propositions <-> Python-API
 *   contract (AGENTS.md); `appendix-formalisation-notes` holds the Lean and
 *   Mathlib infrastructure blocks moved out of the chapters. L1 and L2 are not
 *   checked there; L3 and L4 still are.
 * - REFERENCE_TABLES: in the reference chapters, a Mathlib name or a
 *   declaration in a TABLE ROW is the reference content and is exempt from
 *   L2; their prose is still checked.
 */
export const CODE_BY_DESIGN = new Set(["appendix-mass-binding-algorithms", "appendix-formalisation-notes"]);
export const REFERENCE_TABLES = new Set(["glossary", "notation", "index-of-definitions"]);
/**
 * Single blocks outside those chapters whose TABLE ROWS are generated reference content: the
 * accuracy dashboard's row-dependency table keys each row by its scorecard key (`m_mu`, …).
 * Same rule as REFERENCE_TABLES (L2 in a table row only; the block's prose is still checked).
 * Default 3 of the 2026-12-14 jargon audit (owner: "Yes, all 5 groups with defaults"), #14449.
 */
export const REFERENCE_TABLE_BLOCKS = new Set(["introduction/accuracy-dashboard"]);
/** Public-release / author-meta front-matter chapters (Lean/compute provenance by design), exempt from L1–L5. */
export const FENCED_CHAPTERS = new Set(["authors-note"]);

// ── line preparation ────────────────────────────────────────────────
/** Fenced code blanked; returns raw (math kept) lines. */
function unfence(src: string): string[] {
  let inFence = false;
  return src.split("\n").map((raw) => {
    if (/^\s*(```|~~~)/.test(raw)) {
      inFence = !inFence;
      return "";
    }
    return inFence ? "" : raw;
  });
}
/** Remove display/inline math and the target half of links. */
function stripMath(l: string): string {
  return l.replace(/\$\$[^$]*\$\$/g, " ").replace(/\$[^$]*\$/g, " ").replace(/\]\([^)]*\)/g, "]");
}
const BACKTICK_RE = /`([^`\n]+)`/g;
function stripCode(l: string): string {
  return l.replace(BACKTICK_RE, " ");
}
/** Remove remark-directive wrappers' slug part: :refterm[Text]{#slug}. */
function stripDirectives(l: string): string {
  return l.replace(/\{#[^}]*\}/g, " ");
}

// ── L1 ──────────────────────────────────────────────────────────────
const L1_RES: { sub: string; re: RegExp }[] = [
  { sub: "lean-heading", re: /^#{1,6}\s*Lean\b/ },
  { sub: "lean-word", re: /\bLean(?:'s)?\b/ },
  { sub: "mathlib", re: /\bMathlib\b/ },
  { sub: "formally", re: /\b(?:proved|proven|verified|checked|stated)\s+formally\b|\bformally\s+(?:proved|proven|verified|checked)\b/i },
  { sub: "formalised-in", re: /\bformali[sz](?:ed|ation)\s+(?:in|of|as)\b/i },
  { sub: "discharges-axiom", re: /\bdischarges?\s+the\s+(?:axiom|hypothes[ie]s|field)/i },
  // Active "formalise(s) / formalising" + object is ordinary English ("The LP dual formalises the
  // repulsion-minimisation principle", "Formalising adjacency between successive aeons"): the 2026-12-14
  // jargon audit found every such hit false (owner, default 3: exempt in the checker). The participle and
  // the noun ("not formalised", "formalization"), and a compound such as "formalize-first", still match.
  { sub: "formalise", re: /\bformali[sz](?:ed|ation|ations)\b|\bformali[sz](?:e|es|ing)(?=-)/i },
  { sub: "proof-assistant", re: /\bproof\s+assistant\b|\bkernel[- ]checked\b|\bmachine[- ]checked\b/i },
];

// ── L2 ──────────────────────────────────────────────────────────────
const LEAN_TYPES = new Set(
  ("CommRing Ring Field Semiring CommSemiring Fintype Finset DecidableEq Module Algebra Monoid " +
    "CommMonoid Group CommGroup AddCommGroup AddGroup Add Mul Category MonoidalCategory " +
    "BraidedCategory SymmetricCategory RigidCategory Prop Type Sort Nat Int Rat Real Complex " +
    "Matrix Polynomial LaurentPolynomial LinearMap IsUnit IsDomain Subsingleton Nontrivial " +
    "Functor Equiv Fin Set List Multiset Bool Inhabited Unique Units NoZeroDivisors CharZero " +
    "LinearOrder StarRing TopologicalSpace MetricSpace NormedField IsAlgClosed").split(/\s+/),
);
export function classifyCode(span: string): string | null {
  const s = span.trim();
  if (!s || /[$\\]/.test(s)) return null; // TeX in code: not an identifier
  if (/^(?:def|thm|lem|prop|cor|conj|rem|ex|sim|sec|chap|app|eq|fig|tab|alg|defn|obs):[\w.:-]+$/.test(s)) return "block-id";
  if (/\.lean\b/.test(s)) return "lean-file";
  if (/^(?:QOU|Mathlib|UGB|Leitner2005|CategoryTheory)\.[\w.'₀-₉]+/.test(s)) return "fqn";
  if (/\.(?:py|ts|json|md|sh|toml)\b/.test(s) || /^(?:computations|scripts|tools|folio|docs)\//.test(s)) return "repo-file";
  if (/^\[[A-Z][\w']*(?:\s+[\w'.]+)*\]$/.test(s)) return "typeclass";
  const head = s.split(/\s+/)[0]!;
  if (LEAN_TYPES.has(head) && /^[A-Z][\w']*(?:\s+[\w'.()]+)*$/.test(s)) return "typeclass";
  if (/^[A-Z][a-z0-9]+(?:[A-Z][A-Za-z0-9]*)+(?:\s+[\w'.]+)*$/.test(s)) return "typeclass"; // IsQGeneric, HochschildZero R A
  if (/^[A-Za-z][A-Za-z0-9']*(?:\.[A-Za-z][\w']*)+$/.test(s) && /[a-z]/.test(s)) return "fqn"; // Foo.bar_baz
  if (/^[A-Za-z][A-Za-z0-9']*(?:_[A-Za-z0-9']+)+$/.test(s)) return "decl-name";
  if (/^[a-z][a-z0-9]*[A-Z][A-Za-z0-9']*$/.test(s)) return "decl-name";
  return null;
}

// ── L3 ──────────────────────────────────────────────────────────────
// A quotation is the quoted author's voice, not the paper's: "we" inside
// "..." or “...” is not a person leak (measured 2026-11-21: all 7 L3 hits
// left on main were Einstein, Heisenberg and Wigner quotations).
const QUOTE_RE = /"[^"\n]*"|“[^”\n]*”/g;
export function stripQuotes(l: string): string {
  return l.replace(QUOTE_RE, " ");
}

// `(?<!_\{\s*)us`: the CKM index in $V_{us}$, $N_{us}^2$ is not the pronoun (display math that spans
// lines is not stripped as math; 2026-12-14 jargon audit, owner default 3).
const L3_RE = /\b(?:[Ww]e|[Oo]ur|[Oo]urs|[Oo]urselves|(?<!_\{\s*)us|[Ll]et's|[Ll]et\s+us|[Yy]ou|[Yy]our|[Yy]ours|[Yy]ourself|the\s+reader|Notice\s+what\s+has(?:\s+\*?not\*?)?\s+happened|Notice\s+how|[Pp]ause\s+and|[Ss]top\s+and|[Aa]sk\s+yourself)\b/g;

// ── L4a ─────────────────────────────────────────────────────────────
const Q_TOKEN_RES: { sub: string; re: RegExp }[] = [
  { sub: "q-integer", re: /\[[^\]$]{1,12}\]_\{?q\b/ },
  { sub: "cyclotomic", re: /\\Phi_\{?d\b|\\Phi_\{?[0-9]/ },
  { sub: "su_q", re: /SU\}?_\{?q\b|\\mathrm\{SU\}_q|U_q\(/ },
  { sub: "hecke", re: /\bHecke\b/ },
  { sub: "archimedean-wall", re: /archimedean wall/i },
  { sub: "q-symbol", re: /\$[^$]*(?<![\\A-Za-z])q(?![A-Za-z])[^$]*\$|\bq-(?:deform|integer|analog|number)/ },
];

// ── L5 ──────────────────────────────────────────────────────────────
// Owner rulings 2026-11-24 (`qou-xu3c`) and 2026-12-17 (Directive #79):
// internal project-history labels ("Convention A..D" / "Convention-D",
// `z_A..D`, `\tau_A..D`, `CAL-1..4`, `scope (a)/(b)`, `Stage T0..T4`,
// `anti-fit` / `anti-laundering`), prefix `\triangleright_X` / `\triangleleft_X`
// (renamed `\mathrm{act}_X`), and `"whiskering"` prose must never appear in
// external-reader monograph text. Case-sensitive uppercase `A-D` preserves
// lowercase `$z_c$` (complex branch point / crossing modulus), and binary
// infix `h \triangleright a`, `a \triangleleft b`, `I \triangleleft R`
// (without subscript `_`) remain permitted.
const L5_RES: { sub: string; re: RegExp }[] = [
  {
    sub: "convention-c",
    re: /\b[Cc]onventions?[-\s]+\$?C\$?(?![A-Za-z0-9_])|(?<![A-Za-z0-9_\\])\$?C\$?-conventions?\b/,
  },
  {
    sub: "z-c",
    re: /(?<![A-Za-z\\])z_(?:\{C\}|C(?![A-Za-z0-9_])|\{?\\(?:mathrm|text)\{C\}\}?)/,
  },
  {
    sub: "convention-label",
    re: /\b[Cc]onventions?[-\s]+\$?[ABD]\$?(?![A-Za-z0-9_])|(?<![A-Za-z0-9_\\])\$?[ABD]\$?-conventions?\b/,
  },
  {
    sub: "z-convention",
    re: /(?<![A-Za-z\\])(?:z_(?:\{[ABD]\}|[ABD](?![A-Za-z0-9_])|\{?\\(?:mathrm|text)\{[AD]\}\}?)|\\tau_(?:\{[ABCD]\}|[ABCD](?![A-Za-z0-9_])|\{?\\(?:mathrm|text)\{[ABCD]\}\}?))/,
  },
  {
    sub: "cal-tag",
    re: /\b[Cc][Aa][Ll](?:-|—|–|\\text\{-\}|\s+)[1234]\b|\b(?:[1-4]|no-fourth)-[Cc][Aa][Ll]\b/,
  },
  {
    sub: "prefix-triangle",
    re: /\\triangle(?:right|left)_/,
  },
  {
    sub: "whisker-prose",
    re: /\b[Ww]hisker(?:ing|ed|s)?\b/,
  },
  {
    sub: "scope-ab",
    re: /\b[Ss]cope[-\s]*\([ab]\)|(?:,\s*|\()[Ss]cope\s+[ab]\b/,
  },
  {
    sub: "stage-tag",
    re: /\b[Ss]tage[-\s]*(?:\$?T_?\{?[0-5]\}?\$?|`T_?[0-5]`)(?![A-Za-z0-9_])/,
  },
  {
    sub: "anti-fit",
    re: /\b[Aa]nti-(?:fit|fitting|laundering)\b/,
  },
];

// Internal audit / agent-workflow / meta-drafting prose (2026-12-31):
// scanned on math-, code-, link-target-, and quote-stripped prose so legitimate
// physics/math vocabulary ("spectral gap", "obstruction", "conjecture",
// "register", "Brownian/thermal/molecular ratchet", "spiral/lever arm",
// "cluster expansion") is never flagged.
const L5_AUDIT_META_RE =
  /\b(?:[Aa]udit(?:ed|ing|s)?|[Uu]nwanted\s+terms?|[Ll]edgers?|[Tt]ransparent\s+accounting|(?:[Bb]rutally\s+)?[Hh]onest\s+(?:obstructions?|gaps?|negatives?|verdicts?|boundary|boundaries|audit|accounting|status)|Wave[-\s]+[0-9]+[A-Za-z]?|Mission[-\s]+[0-9]+[A-Za-z]?|Pillar[-\s]+T?[0-9]+[A-Za-z]?|Target[-\s]+[0-9]+[A-Za-z]?|Arm[-\s]+(?:[A-Z](?![a-z])|[0-9]+[A-Za-z]?)|[Nn]o\s+arm\s+selected|Cluster[-\s]+[0-9]+[A-Za-z]?|PRs?\s*#[0-9]+|[Bb]eans?\s+qou-[a-z0-9]+|[Ff]ake\s+retirements?|[Qq]uarantin(?:e|ed|es|ing)|(?<!Brownian\s)(?<!thermal\s)(?<!molecular\s)[Rr]atchet(?:ed|ing|s)?|[Ss]trangler|[Ss]corecards?|[Ww]orktrees?)\b/g;

export function scanText(src: string, opts: { premature?: boolean; prematureAdvisory?: boolean } = {}): LeakHit[] {
  const hits: LeakHit[] = [];
  unfence(src).forEach((raw, i) => {
    const line = i + 1;
    const rawNoTarget = raw.replace(/\]\([^)]*\)/g, "]");
    const noMath = stripDirectives(stripMath(raw));
    const prose = stripCode(noMath);
    const unquotedProse = stripQuotes(prose);
    for (const { sub, re } of L1_RES) {
      const m = prose.match(re);
      // "formalise" is also ordinary mathematical English ("this formalises
      // faster-than-viscous growth"): measured 16/20 on a sample, so it is
      // advisory; every other L1 form measured 30/30 and fails.
      if (m) { hits.push({ cls: "L1", criterion: "leak-lean-prose", sub, line, text: m[0], advisory: sub === "formalise" }); break; }
    }
    for (const m of noMath.matchAll(BACKTICK_RE)) {
      const sub = classifyCode(m[1]!);
      if (sub) hits.push({ cls: "L2", criterion: "leak-lean-ident", sub, line, text: m[0] });
    }
    for (const m of unquotedProse.matchAll(L3_RE))
      hits.push({ cls: "L3", criterion: "leak-person", sub: m[0].toLowerCase().replace(/[*_]/g, "").replace(/\s+/g, " "), line, text: m[0] });
    if (opts.premature)
      for (const { sub, re } of Q_TOKEN_RES) {
        // `\dim_q` is the categorical (quantum) dimension tr(id_X), which
        // Chapter 1 defines in its own definitions; it is not premature use of
        // the substrate parameter q (owner ruling 2026-11-21).
        const m = raw.replace(/\\dim_q\b/g, "\\dim").match(re);
        if (m) { hits.push({ cls: "L4", criterion: "leak-reading-order", sub: `premature-${sub}`, line, text: m[0].slice(0, 60), advisory: opts.prematureAdvisory }); break; }
      }
    for (const { sub, re } of L5_RES) {
      const m = rawNoTarget.match(re);
      if (m) hits.push({ cls: "L5", criterion: "leak-convention-c", sub, line, text: m[0] });
    }
    for (const m of unquotedProse.matchAll(L5_AUDIT_META_RE))
      hits.push({ cls: "L5", criterion: "leak-convention-c", sub: "audit-meta", line, text: m[0] });
  });
  return hits;
}

// ── reading order ───────────────────────────────────────────────────
export interface BlockRec {
  idx: number;
  chapter: string;
  section: string;
  /** The enclosing `ssec:` container, when the block sits in one ("" otherwise). */
  subsection?: string;
  name: string;
  md: string;
  label?: string;
  /** An introduction block (`introduction(...)` or `meta.position: "opening"`). */
  intro?: boolean;
  /** The labels in the manifest's `uses: [...]`. */
  uses?: string[];
}
function collect(node: any, chapter: string, section: string, base: string, out: BlockRec[], subsection = "") {
  if (!node || typeof node !== "object") return;
  const lbl = typeof node.label === "string" ? node.label : "";
  const sec = lbl.startsWith("sec:") ? lbl : section;
  const ssec = lbl.startsWith("ssec:") ? lbl : lbl.startsWith("sec:") ? "" : subsection;
  if (Array.isArray(node.blocks))
    for (const b of node.blocks) {
      const name = typeof b === "string" ? b : b?.ref ?? b?.name ?? b?.id;
      if (typeof name !== "string") continue;
      out.push({ idx: out.length, chapter, section: sec, subsection: ssec, name, md: join(base, `${name}.md`) });
    }
  for (const k of ["sections", "subsections", "children"]) if (Array.isArray(node[k])) for (const c of node[k]) collect(c, chapter, sec, base, out, ssec);
}
const tsTranspiler = new Bun.Transpiler({ loader: "ts" });
const HAS_EXTERNAL_WORKSPACE =
  existsSync(join(process.cwd(), "folio-assistant-sci", "schemas", "mathpaper-vocabulary.ts")) &&
  existsSync(join(process.cwd(), "cat-harness-tools", "schemas", "builders.ts"));

/**
 * Load a paper or chapter manifest `.ts` file. Tries native dynamic `import()`
 * when the external workspace packages (`folio-assistant-sci`, `cat-harness-tools`)
 * are mounted; otherwise transpiles the manifest with identity builder stubs
 * (so linked git worktrees and minimal CI checkouts run fast without throwing).
 */
async function loadManifest(absPath: string): Promise<any> {
  if (HAS_EXTERNAL_WORKSPACE) {
    try {
      return (await import(absPath)).default;
    } catch {
      // Fall through to stubbed transpilation.
    }
  }
  const raw = readFileSync(absPath, "utf8");
  const stripped = raw
    .replace(/^\s*import\s[\s\S]*?from\s+["'][^"']+["']\s*;?\s*$/gm, "")
    .replace(/\bexport\s+default\b/, "return ");
  const js = tsTranspiler.transformSync(stripped);
  const id = <T,>(x: T): T => x;
  const paperIdentity = { title: "", authors: [], date: "" };
  const fn = new Function(
    "paper",
    "chapter",
    "chapterRef",
    "section",
    "sectionRef",
    "subsection",
    "appendix",
    "folio",
    "document",
    "paperRef",
    "paperIdentity",
    js,
  );
  return fn(id, id, id, id, id, id, id, id, id, id, paperIdentity);
}

export async function readingOrder(paperDir: string): Promise<BlockRec[]> {
  const paperName = paperDir.split("/").filter(Boolean).pop()!;
  const paper: any = await loadManifest(join(process.cwd(), paperDir, `${paperName}.ts`));
  const out: BlockRec[] = [];
  for (const c of paper.chapters) {
    const dir = c.dir ?? c.uri;
    const base = join(paperDir, dir);
    const chPath = join(process.cwd(), base, `${dir}.ts`);
    if (!existsSync(chPath)) continue;
    collect(await loadManifest(chPath), dir, "", base, out);
  }
  for (const b of out) {
    const ts = b.md.replace(/\.md$/, ".ts");
    if (!existsSync(ts)) continue;
    const src = readFileSync(ts, "utf8");
    b.label = src.match(/\blabel:\s*"([^"]+)"/)?.[1];
    b.intro = /\bintroduction\s*\(/.test(src) || /\bposition:\s*"opening"/.test(src);
    const u = src.match(/\buses:\s*\[([^\]]*)\]/)?.[1];
    if (u) b.uses = [...u.matchAll(/"([^"]+)"/g)].map((m) => m[1]!);
  }
  return out;
}

const LINK_RE = /\]\(#([^)\s]+)\)/g;

/** A block named as an introduction (`foo-intro`, `intro-foo`, `intro`), the convention qa-content-audit uses for Q5. */
export const INTRO_NAME_RE = /-intro$|^intro-|^intro$/;
/**
 * A table header row whose cell is exactly "Lean" (`| Label | Title | Chapter | Lean |`, written by
 * scripts/gen-volume-indices.ts): in an index the Lean column is the reference content (2026-12-14 jargon
 * audit, owner default 3). `next` is the following line, which must be the `|---|` separator.
 */
export function isLeanColumnHeader(line: string, next: string): boolean {
  return /^\s*\|.*\|\s*Lean\s*\|\s*$/.test(line) && /^\s*\|[\s:|-]+\|\s*$/.test(next);
}
const isIntro = (b: BlockRec | undefined) => !!b && (!!b.intro || INTRO_NAME_RE.test(b.name));
/**
 * A section intro that follows the chapter's own opening intro (owner card 2026-12-14 23:42Z, "Checker
 * fixes for subsection intros"): `b` is an intro named after its section (`sec:foo` -> `foo-intro` or
 * `intro-foo`), and every block before it in that section is an intro, the first of which opens the
 * chapter. A second intro further into a section, or one not named after its section, is not exempt.
 */
export function opensSectionAfterChapterIntro(order: BlockRec[], b: BlockRec): boolean {
  if (!isIntro(b) || !b.section.startsWith("sec:")) return false;
  const stem = b.section.slice(4);
  if (b.name !== `${stem}-intro` && b.name !== `intro-${stem}`) return false;
  let i = b.idx - 1;
  for (; i >= 0; i--) {
    const p = order[i]!;
    if (p.chapter !== b.chapter || p.section !== b.section) break;
    if (!isIntro(p)) return false;
  }
  const first = order[i + 1]!;
  return first !== b && (i < 0 || order[i]!.chapter !== b.chapter);
}
/**
 * The opening intro of an `ssec:` subsection (its first block) may point ahead within that subsection,
 * as a section's opening intro may (owner card 2026-12-14 23:42Z). Links out of the subsection still count.
 */
export function opensSubsection(order: BlockRec[], b: BlockRec): boolean {
  if (!isIntro(b) || !b.subsection) return false;
  const prev = b.idx > 0 ? order[b.idx - 1] : undefined;
  return !prev || prev.chapter !== b.chapter || prev.subsection !== b.subsection;
}
const DISPLAY_KINDS = new Set(["fig", "tbl", "sim"]);
/**
 * A figure, table or simulator and its own sibling display (owner card 2026-12-14 23:42Z): both blocks are
 * `fig:`/`tbl:`/`sim:`, in the same section with only such displays between them, and one label body equals
 * the other or extends it at a hyphen (`fig:facet-split-net-depth2` and `sim:facet-split-net`).
 */
export function isSiblingDisplay(order: BlockRec[], a: BlockRec, t: BlockRec): boolean {
  if (!a.label || !t.label || !DISPLAY_KINDS.has(kindOf(a)) || !DISPLAY_KINDS.has(kindOf(t))) return false;
  if (a.chapter !== t.chapter || a.section !== t.section) return false;
  const [lo, hi] = a.idx < t.idx ? [a.idx, t.idx] : [t.idx, a.idx];
  for (let i = lo + 1; i < hi; i++) if (!DISPLAY_KINDS.has(kindOf(order[i]))) return false;
  const x = a.label.slice(a.label.indexOf(":") + 1), y = t.label.slice(t.label.indexOf(":") + 1);
  const [s, l] = x.length <= y.length ? [x, y] : [y, x];
  return l === s || l.startsWith(`${s}-`);
}
const STATEMENT_KINDS = new Set(["thm", "prop", "lem", "cor", "conj", "def"]);
const COMPANION_KINDS = new Set(["rem", "prf", "ex"]);
const kindOf = (b: BlockRec | undefined) => b?.label?.split(":")[0] ?? "";
/**
 * The companion of a statement: the remark, proof or example block that comes next in reading order, in
 * the same section, after the statement and its own proof (`<name>-proof`). A link from the statement or
 * from its own proof to that block reads as "see the remark that follows", not as a forward reference
 * (2026-12-14 jargon audit, owner default 2). Returns its index, or undefined.
 */
export function companionIdx(order: BlockRec[], b: BlockRec): number | undefined {
  let end: number;
  if (STATEMENT_KINDS.has(kindOf(b))) {
    const n = order[b.idx + 1];
    end = n && kindOf(n) === "prf" && n.name.startsWith(b.name) ? b.idx + 1 : b.idx;
  } else if (kindOf(b) === "prf") {
    const p = order[b.idx - 1];
    if (!p || !STATEMENT_KINDS.has(kindOf(p)) || !b.name.startsWith(p.name)) return undefined;
    end = b.idx;
  } else return undefined;
  const c = order[end + 1];
  if (!c || c.chapter !== b.chapter || c.section !== b.section || !COMPANION_KINDS.has(kindOf(c))) return undefined;
  return c.idx;
}
/**
 * A data table that belongs to `b`: a `tbl:` block whose `uses` names `b`'s label, reached from `b` through
 * nothing but such tables (`rem:…-catalogue` followed by its `tbl:…-tableN-data` blocks; 2026-12-14 jargon
 * audit, owner default 3). The name-prefix rule misses these because the names differ.
 */
export function isOwnDataTable(order: BlockRec[], b: BlockRec, t: number): boolean {
  if (!b.label) return false;
  for (let i = b.idx + 1; i <= t; i++) {
    const x = order[i]!;
    if (kindOf(x) !== "tbl" || !x.uses?.includes(b.label)) return false;
  }
  return t > b.idx;
}
/**
 * A "conditional on" banner: the bold heading that opens a statement block
 * and names the conjecture it depends on, e.g.
 * `**Proposition (conditional on [..](#conj:x)).**`. Owner ruling 2026-11-21
 * ("Allow banner links"): a banner may point to a later conjecture, because
 * dropping it would make a conditional result read as unconditional.
 */
const BANNER_RE = /\*\*\s*(?:(?:Theorem|Proposition|Lemma|Corollary|Conjecture|Definition)\b[^*]*?\(conditional on|\(?Conditional on\b|Within\b[^*]*?;\s*conditional on\b)[\s\S]*?\*\*/gi;

/** 0-based line indices covered by conditional banners in `src`. */
export function bannerLines(src: string): Set<number> {
  const out = new Set<number>();
  for (const m of src.matchAll(BANNER_RE)) {
    const start = src.slice(0, m.index).split("\n").length - 1;
    const end = start + m[0].split("\n").length - 1;
    for (let i = start; i <= end; i++) out.add(i);
  }
  return out;
}
export interface FileReport { file: string; chapter: string; hits: LeakHit[] }

export async function auditSingleVolume(
  paperDir: string,
  classes: Set<LeakClass>,
  onlyFiles?: ReadonlySet<string>,
): Promise<{ scanned: number; reports: FileReport[] }> {
  const order = await readingOrder(paperDir);
  const labelIdx = new Map<string, number>();
  for (const b of order) if (b.label && !labelIdx.has(b.label)) labelIdx.set(b.label, b.idx);
  // An index row reproduces another block's title. A title from a
  // CODE_BY_DESIGN chapter is checked (and exempt) at its source, so the
  // copy in a reference table inherits that exemption; the paper's own
  // reference-table prose is still checked.
  const codeLabels = new Set(order.filter((b) => b.label && CODE_BY_DESIGN.has(b.chapter)).map((b) => b.label!));
  const rowFromCodeChapter = (l: string) => {
    const m = /^\s*\|\s*\[[^\]]*\]\(#([^)\s]+)\)/.exec(l);
    return !!m && codeLabels.has(m[1]!);
  };
  // In the 5-volume split, `sec:aether-parameter` lives in Vol 0 (`meqou-foundations`).
  // Volumes that do not contain `sec:aether-parameter` follow it, so `qIntro = -1`
  // (no block in Vols 1–4 is before `q` is introduced).
  const qIntro = order.find((b) => b.section === Q_INTRO_SECTION)?.idx ?? -1;
  const reports: FileReport[] = [];
  let scanned = 0;
  for (const b of order) {
    const rel = relative(process.cwd(), b.md);
    if (onlyFiles && !onlyFiles.has(rel)) continue;
    if (!existsSync(b.md)) continue;
    scanned++;
    if (FENCED_CHAPTERS.has(b.chapter)) continue;
    const src = readFileSync(b.md, "utf8");
    // An outro may name what the next chapter introduces.
    const preview = PREVIEW_CHAPTERS.has(b.chapter);
    const premature = b.idx < qIntro && !b.name.startsWith("outro-") && !preview;
    const srcLines = src.split("\n");
    let hits = scanText(src, { premature, prematureAdvisory: false })
      .filter((h) => classes.has(h.cls))
      .filter((h) => !(CODE_BY_DESIGN.has(b.chapter) && (h.cls === "L1" || h.cls === "L2" || h.cls === "L5")))
      .filter((h) => !((REFERENCE_TABLES.has(b.chapter) || REFERENCE_TABLE_BLOCKS.has(`${b.chapter}/${b.name}`)) && h.cls === "L2" && /^\s*\|/.test(srcLines[h.line - 1] ?? "")))
      .filter((h) => !(REFERENCE_TABLES.has(b.chapter) && (h.cls === "L1" || h.cls === "L2") && rowFromCodeChapter(srcLines[h.line - 1] ?? "")))
      .filter((h) => !(REFERENCE_TABLES.has(b.chapter) && h.cls === "L1" && h.sub === "lean-word" && isLeanColumnHeader(srcLines[h.line - 1] ?? "", srcLines[h.line] ?? "")));
    const banners = bannerLines(src);
    // An introduction that opens its section, chapter or paper may name what follows (owner, 2026-12-01:
    // "need new content block called "intrdouction" that exists as first of section/chapter/paper and is
    // allowed forward refs/ w/o flags"). Only when it is really first: otherwise it is flagged as before.
    const prev = b.idx > 0 ? order[b.idx - 1] : undefined;
    const opensContainer = !prev || prev.section !== b.section || prev.chapter !== b.chapter;
    // A block named `*-intro` / `intro-*` is an introduction too (the Q5 convention); most section intros
    // are plain `prose(...)` blocks that carry neither marker (2026-12-14 jargon audit, owner default 2).
    const introExempt = (isIntro(b) && opensContainer) || opensSectionAfterChapterIntro(order, b);
    const subsectionIntro = opensSubsection(order, b);
    const companion = companionIdx(order, b);
    if (classes.has("L4") && !preview && !introExempt)
      unfence(src).forEach((raw, i) => {
        if (banners.has(i)) return;
        for (const m of raw.matchAll(LINK_RE)) {
          const t = labelIdx.get(m[1]!);
          if (t === undefined || t <= b.idx) continue;
          const tb = order[t]!;
          // back matter, and a block's own table/data sibling, are not anachronisms
          if (BACK_MATTER.has(tb.chapter) || tb.name.startsWith(b.name) || isOwnDataTable(order, b, t)) continue;
          // a statement's pointer to the remark/proof/example right after it (owner default 2, 2026-12-14)
          if (t === companion) continue;
          // an opening subsection intro, within its subsection; a display's own sibling display (owner card 2026-12-14 23:42Z)
          if (subsectionIntro && tb.chapter === b.chapter && tb.subsection === b.subsection) continue;
          if (isSiblingDisplay(order, b, tb)) continue;
          hits.push({
            cls: "L4", criterion: "leak-reading-order",
            sub: tb.chapter !== b.chapter ? "forward-link-cross-chapter"
              : tb.section !== b.section ? "forward-link-later-section" : "forward-link-same-section",
            line: i + 1, text: m[1]!,
            advisory: false,
          });
        }
      });
    if (hits.length) reports.push({ file: rel, chapter: b.chapter, hits });
  }
  return { scanned, reports };
}

export async function audit(
  paperDir: string | readonly string[] = discoverPaperDirs(),
  classes: Set<LeakClass> = new Set<LeakClass>(["L1", "L2", "L3", "L4", "L5"]),
  onlyFiles?: ReadonlySet<string>,
): Promise<{ scanned: number; reports: FileReport[] }> {
  const dirs = typeof paperDir === "string" ? [paperDir] : [...paperDir];
  let scanned = 0;
  const reports: FileReport[] = [];
  for (const dir of dirs) {
    const res = await auditSingleVolume(dir, classes, onlyFiles);
    scanned += res.scanned;
    reports.push(...res.reports);
  }
  return { scanned, reports };
}

if (import.meta.main) {
  const args = process.argv.slice(2);
  const json = args.includes("--json");
  const quiet = args.includes("--quiet");
  const ci = args.indexOf("--class");
  const classes = new Set<LeakClass>(
    (ci >= 0 ? args[ci + 1]! : "L1,L2,L3,L4,L5").split(",") as LeakClass[],
  );
  const explicitDirs = args.filter((a, i) => !a.startsWith("--") && args[i - 1] !== "--class");
  const paperDirs = explicitDirs.length ? explicitDirs : discoverPaperDirs();
  const { scanned, reports } = await audit(paperDirs, classes);
  const failing = reports.filter((r) => r.hits.some((h) => !h.advisory)).length;
  if (json) console.log(JSON.stringify({ volumes: paperDirs, scanned, failing, reports }, null, 2));
  else {
    if (!quiet) for (const r of reports) for (const h of r.hits)
      console.log(`${r.file}:${h.line}  [${h.cls} ${h.sub}${h.advisory ? " (advisory)" : ""}]  ${h.text}`);
    const by: Record<string, number> = {};
    for (const r of reports) for (const h of r.hits) if (!h.advisory) by[h.cls] = (by[h.cls] ?? 0) + 1;
    console.log(`voice-leak-audit: ${failing} of ${scanned} block(s) fail across ${paperDirs.length} volume(s); hits ${JSON.stringify(by)}`);
  }
  process.exit(failing ? 1 : 0);
}
