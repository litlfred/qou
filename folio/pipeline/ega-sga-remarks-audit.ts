#!/usr/bin/env bun
/**
 * Franco-Russian Pure-Mathematics Chapter Architecture Audit & Draining Ratchet
 * (`qou-egb0`: `Spine -> Задачи -> Notes et remarques / Compléments`).
 *
 * Enforces the owner-approved three-part pure-mathematics chapter silhouette
 * (2026-12-08; see `skills/local/one-voice-style-guide.md`):
 *
 *   1. Deductive Spine: `def / lem / prop / thm / prf / cor / conj / alg / comp`
 *      (plus only spine-coupled `ex:*` and `rem:*` blocks depended on by
 *      downstream same-chapter spine blocks, keeping intra-chapter forward
 *      references at 0).
 *   2. Worked Instantiations (`sec:<chapter>-zadachi`): pure-math sink `ex:*`
 *      blocks under authentic Russian Cyrillic headings:
 *        `Задачи: <description of what the problems cover>` (owner, 2026-12-14:
 *        never a bare `Worked Problems`)
 *      (NEVER Latin `"Zadachi:"`).
 *   3. EGA/SGA Commentary (`sec:<chapter>-complements`): pure-math sink `rem:*`
 *      blocks under authentic accented French headings:
 *        - single section (`<= 35` blocks): `Notes et remarques: <description>`
 *          (never a bare `Notes and Remarks`)
 *        - sub-split (`> 35` blocks, each leaf `<= 35`):
 *          `Compléments sur <sujet français accentué>: <locale translation>`
 *
 * Order (owner, 2026-12-14): in EVERY chapter the French and Russian sections
 * are the last sections; no body section may follow them.
 *
 * Scope (`FRANCO_RUSSIAN_MATH_SCOPE`):
 *   - 10 full pure-mathematics chapters/annexes: Chs 1, 2, 3, 4, 5, 6, 7, 10, 11, App D.
 *   - 3 pure-mathematics section slices of bridge chapters:
 *       * Ch 8 `knots-particles-confinement`: `§§8.1–8.6` only
 *       * Ch 12 `mass-theory`: algebraic/analytic sections `§§12.1–12.47` only
 *         (excluding `sec:mass-physical-face` and `sec:mass-open-problems`)
 *       * Ch 21 `information-theory`: pure-math complexity/dynamics/bandwidth/
 *         spectral sections only
 *   - Strictly EXCLUDES all 9 physics/phenomenology/chemistry chapters
 *     (`Chs 13–20, 22`), `Ch 9 eightfold-way`, front matter, and reference/code
 *     annexes (`"does not apply to phys"`).
 *
 * Modes:
 *   default (ratchet)  Exit 0 when 0 hard violations exist and no chapter's
 *                      mid-spine sink `ex:*` or `rem:*` count exceeds
 *                      `folio/pipeline/ega-sga-remarks-baseline.json`. Flags
 *                      any newly added mid-spine sink `ex:*` / `rem:*` immediately.
 *   --shrink           Lower baseline counts to `min(baseline, live)` as
 *                      Batches 1–4 relocate sink blocks into `Задачи` and
 *                      `Notes et remarques` / `Compléments`.
 *   --init             Initialize baseline JSON (refuses if already present).
 *   --strict           Exit 1 if any hard violation OR any remaining mid-spine
 *                      sink `ex:*` / `rem:*` exists in an in-scope chapter.
 *   --json             Emit structured JSON report.
 */
import { existsSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
import { join, resolve } from "node:path";

export const DEFAULT_PAPER_DIR = "folio/quantum-observable-universe";
export const DEFAULT_BASELINE_PATH = "folio/pipeline/ega-sga-remarks-baseline.json";
export const MAX_TERMINAL_LEAF_BLOCKS = 35;

export interface ChapterScopeRule {
  mode: "all" | "include" | "exclude";
  sections?: ReadonlySet<string>;
  note: string;
}

export const FRANCO_RUSSIAN_MATH_SCOPE: Readonly<Record<string, ChapterScopeRule>> = {
  "quantum-universes": { mode: "all", note: "Ch 1 (full pure-math chapter)" },
  "quantum-observable-universes": { mode: "all", note: "Ch 2 (full pure-math chapter)" },
  "models-of-qous": { mode: "all", note: "Ch 3 (full pure-math model gallery)" },
  "lifting-and-descent": { mode: "all", note: "Ch 4 (full pure-math chapter)" },
  "braids-and-knots": { mode: "all", note: "Ch 5 (full pure-math chapter)" },
  "quantum-networks-and-entanglement": { mode: "all", note: "Ch 6 (full pure-math chapter)" },
  "brings-surface": { mode: "all", note: "Ch 7 (full pure-math chapter)" },
  "knots-particles-confinement": {
    mode: "include",
    sections: new Set([
      "sec:interactions-are-pairwise",
      "sec:nucleon-derivation",
      "sec:hadron-algebra",
      "sec:skein-particle-generation",
      "sec:borromean-reidemeister",
      "sec:confinement-level",
    ]),
    note: "Ch 8 §§8.1–8.6 algebraic skein/confinement slice only",
  },
  "mass-endomorphism": { mode: "all", note: "Ch 10 (full pure-math chapter)" },
  "climax-volume-mass": { mode: "all", note: "Ch 11 (full pure-math chapter)" },
  "mass-theory": {
    mode: "exclude",
    sections: new Set(["sec:mass-physical-face", "sec:mass-open-problems"]),
    note: "Ch 12 §§12.1–12.47 algebraic/spectral slice (excludes physical face & open problems)",
  },
  "information-theory": {
    mode: "include",
    sections: new Set([
      "sec:info-time-computation",
      "sec:golden-julia-dynamics",
      "sec:skein-trace-bandwidth-rigidity",
      "sec:q-heat-kernel-analysis",
      "sec:incompleteness-horizon",
    ]),
    note: "Ch 21 pure-math complexity/dynamics/bandwidth/spectral sections only",
  },
  "appendix-surreals": { mode: "all", note: "App D (pure-math non-Archimedean/surreal annex)" },
};

/** Physics, phenomenology, chemistry, front-matter, and reference chapters strictly excluded. */
export const EXCLUDED_CHAPTERS: ReadonlySet<string> = new Set([
  "introduction",
  "authors-note",
  "eightfold-way",
  "nuclear-interactions",
  "gravity-spacetime",
  "predicted-spectra",
  "observations",
  "molecular-construction",
  "organic-chemistry",
  "fluid-dynamics",
  "stochastic-mechanics",
  "measurement-observation",
  "appendix-knot-periodic-table",
  "appendix-mass-binding-algorithms",
  "appendix-standard-model",
  "appendix-formalisation-notes",
  "notation",
  "appendix-classical-results",
]);

export const SPINE_LABEL_PREFIXES = [
  "def:",
  "lem:",
  "prop:",
  "thm:",
  "cor:",
  "conj:",
  "prf:",
  "alg:",
  "comp:",
] as const;

export type TerminalKind = "body" | "zadachi" | "complements";

export interface HeaderClassification {
  terminalKind: TerminalKind;
  violation?: {
    criterion: "latin-zadachi-header" | "unaccented-complements-header" | "malformed-bilingual-header" | "generic-bilingual-subtitle";
    message: string;
  };
}

/**
 * Classify a section/subsection title + label against the Franco-Russian
 * bilingual section-header convention.
 */
export function classifySectionHeader(title: string, label = ""): HeaderClassification {
  const t = title.trim();
  const l = label.trim();

  // Catch forbidden Latin transliteration "Zadachi:" / "Zadachi —"
  if (/^Zadachi\b/i.test(t)) {
    return {
      terminalKind: "zadachi",
      violation: {
        criterion: "latin-zadachi-header",
        message: `Section "${t}" (${l || "no-label"}) uses Latin "Zadachi"; must use Russian Cyrillic "Задачи: <locale translation>".`,
      },
    };
  }

  // Catch unaccented French "Complements sur ..."
  if (/^Complements\s+sur\b/i.test(t)) {
    return {
      terminalKind: "complements",
      violation: {
        criterion: "unaccented-complements-header",
        message: `Section "${t}" (${l || "no-label"}) omits the French acute accent; must use "Compléments sur <sujet français accentué>: <locale translation>".`,
      },
    };
  }

  // Authentic Russian Cyrillic Задачи header
  if (/^Задачи(?:\b|:)/.test(t) || /^s?sec:.*-zadachi(?:-|$)/.test(l)) {
    if (!/^Задачи:\s+\S/.test(t)) {
      return {
        terminalKind: "zadachi",
        violation: {
          criterion: "malformed-bilingual-header",
          message: `Section "${t}" (${l || "no-label"}) must follow "Задачи: <locale translation>" with a non-empty subtitle after ": ".`,
        },
      };
    }
    if (isGenericSubtitle(t)) return { terminalKind: "zadachi", violation: genericSubtitle(t, l) };
    return { terminalKind: "zadachi" };
  }

  // Authentic French Notes et remarques / Compléments sur ... header
  if (
    /^Notes\s+et\s+remarques\b/i.test(t) ||
    /^Compléments\s+sur\b/.test(t) ||
    /^s?sec:.*-(?:complements|notes-and-remarks)(?:-|$)/.test(l)
  ) {
    const validNotes = /^Notes et remarques:\s+\S/.test(t);
    const validComp = /^Compléments sur [^:]+:\s+\S/.test(t);
    if (!validNotes && !validComp) {
      return {
        terminalKind: "complements",
        violation: {
          criterion: "malformed-bilingual-header",
          message:
            `Section "${t}" (${l || "no-label"}) must follow either ` +
            `"Notes et remarques: <locale translation>" (<= 35 blocks) or ` +
            `"Compléments sur <sujet français accentué>: <locale translation>".`,
        },
      };
    }
    if (isGenericSubtitle(t)) return { terminalKind: "complements", violation: genericSubtitle(t, l) };
    return { terminalKind: "complements" };
  }

  return { terminalKind: "body" };
}

/**
 * Owner, 2026-12-14: a French or Russian section title is
 * "<foreign tag>: <description of what this section covers>". A bare
 * translation of the tag ("Worked Problems", "Notes and Remarks") says
 * nothing about the section, so it is not a description.
 */
const GENERIC_SUBTITLE_RE = /^(?:worked\s+problems|problems|exercises|notes\s+and\s+remarks|notes|remarks|complements)\.?$/i;

export function isGenericSubtitle(title: string): boolean {
  const i = title.indexOf(":");
  return i >= 0 && GENERIC_SUBTITLE_RE.test(title.slice(i + 1).trim());
}

function genericSubtitle(t: string, l: string): HeaderClassification["violation"] {
  return {
    criterion: "generic-bilingual-subtitle",
    message: `Section "${t}" (${l || "no-label"}) needs "<foreign tag>: <description of what the section covers>", not a translation of the tag (owner, 2026-12-14).`,
  };
}

const DEICTIC_OPENER_RE =
  /\b(?:above|preceding|this\s+(?:theorem|proposition|definition|lemma|corollary|conjecture|identity|construction|formula|result))\b|^\s*Here\b/i;

export function extractFirstSentence(mdSrc: string): string {
  const trimmed = mdSrc.trim();
  if (!trimmed) return "";
  const firstPara = trimmed.split(/\n\s*\n/, 1)[0]!.trim();
  const protectedMath = firstPara.replace(/\$\$[\s\S]*?\$\$|\$[^$\n]*\$/g, "MATH");
  const m = /[.!?](?:\s|$)/.exec(protectedMath);
  return m ? firstPara.slice(0, m.index + 1).trim() : firstPara;
}

export function hasDeicticWithoutBacklink(mdSrc: string): { bad: boolean; sentence: string } {
  const s1 = extractFirstSentence(mdSrc);
  if (!s1) return { bad: false, sentence: "" };
  const hasBacklink = /\]\(#[a-zA-Z0-9_.:-]+\)/.test(s1);
  if (hasBacklink) return { bad: false, sentence: s1 };
  return { bad: DEICTIC_OPENER_RE.test(s1), sentence: s1 };
}

function parseStringArray(tsSrc: string, key: string): string[] {
  const m = new RegExp(`\\b${key}\\s*:\\s*\\[([\\s\\S]*?)\\]`).exec(tsSrc);
  if (!m) return [];
  const out: string[] = [];
  for (const sm of m[1]!.matchAll(/["']([^"']+)["']/g)) out.push(sm[1]!);
  return out;
}

function parseInterprets(tsSrc: string): string[] {
  const arr = parseStringArray(tsSrc, "interprets");
  if (arr.length) return arr;
  const m = /\binterprets\s*:\s*["']([^"']+)["']/.exec(tsSrc);
  return m ? [m[1]!] : [];
}

function parseOf(tsSrc: string): string[] {
  const m = /\bof\s*:\s*["']([^"']+)["']/.exec(tsSrc);
  return m ? [m[1]!] : [];
}

export function parseMdBlockRefs(mdSrc: string): string[] {
  let inFence = false;
  const lines: string[] = [];
  for (const line of mdSrc.split("\n")) {
    if (/^\s*(?:```|~~~)/.test(line)) {
      inFence = !inFence;
      continue;
    }
    if (!inFence) lines.push(line);
  }
  const clean = lines.join("\n");
  const seen = new Set<string>();
  const out: string[] = [];
  for (const m of clean.matchAll(/\]\(#([a-zA-Z0-9_.:-]+)\)/g)) {
    if (!seen.has(m[1]!)) {
      seen.add(m[1]!);
      out.push(m[1]!);
    }
  }
  for (const m of clean.matchAll(
    /`((?:def|lem|prop|thm|cor|conj|prf|alg|comp|rem|ex|prose|sec|chap|app|tbl|fig|sim|ax):[a-zA-Z0-9_.:-]+)`/g,
  )) {
    if (!seen.has(m[1]!)) {
      seen.add(m[1]!);
      out.push(m[1]!);
    }
  }
  return out;
}

export function isSectionInScope(chapterDir: string, sectionLabel: string, parentLabel = ""): boolean {
  const rule = FRANCO_RUSSIAN_MATH_SCOPE[chapterDir];
  if (!rule) return false;
  if (rule.mode === "all") return true;
  const hit =
    (sectionLabel && rule.sections?.has(sectionLabel)) ||
    (parentLabel && rule.sections?.has(parentLabel));
  return rule.mode === "include" ? Boolean(hit) : !hit;
}

export interface AuditViolation {
  chapter: string;
  criterion:
    | "latin-zadachi-header"
    | "unaccented-complements-header"
    | "malformed-bilingual-header"
    | "terminal-section-over-limit"
    | "terminal-section-order"
    | "terminal-deictic-opener"
    | "terminal-cross-order";
  target: string;
  message: string;
}

export interface ChapterAuditSummary {
  chapter: string;
  scopeNote: string;
  totalBlocks: number;
  inScopeBlocks: number;
  totalEx: number;
  spineCoupledEx: number;
  movableSinkEx: number;
  midSpineSinkEx: number;
  inZadachiEx: number;
  totalRem: number;
  spineCoupledRem: number;
  zadachiCoupledRem: number;
  movableSinkRem: number;
  midSpineSinkRem: number;
  inComplementsRem: number;
  midSpineSinkExSlugs: string[];
  midSpineSinkRemSlugs: string[];
}

export interface FullAuditReport {
  paperDir: string;
  chapters: ChapterAuditSummary[];
  violations: AuditViolation[];
  totals: {
    inScopeChapters: number;
    movableSinkEx: number;
    midSpineSinkEx: number;
    inZadachiEx: number;
    movableSinkRem: number;
    midSpineSinkRem: number;
    inComplementsRem: number;
    hardViolations: number;
  };
}

export interface BaselineCounts {
  schema: "ega-sga-remarks-baseline/v1";
  note: string;
  chapters: Record<string, { midSpineSinkEx: number; midSpineSinkRem: number }>;
}

interface SectionWalkNode {
  title: string;
  label: string;
  parentLabel: string;
  depth: number;
  isLeaf: boolean;
  blocks: string[];
  terminalKind: TerminalKind;
}

function walkSections(
  nodes: unknown[],
  parentLabel: string,
  inheritedTerminal: TerminalKind,
  depth: number,
  chapterDir: string,
  sectionsOut: SectionWalkNode[],
  violations: AuditViolation[],
): void {
  for (const raw of nodes) {
    if (!raw || typeof raw !== "object") continue;
    const s = raw as Record<string, unknown>;
    const title = typeof s.title === "string" ? s.title : "";
    const label = typeof s.label === "string" ? s.label : "";
    const cls = classifySectionHeader(title, label);
    if (cls.violation) {
      violations.push({
        chapter: chapterDir,
        criterion: cls.violation.criterion,
        target: label || title,
        message: cls.violation.message,
      });
    }
    const effectiveTerminal: TerminalKind =
      cls.terminalKind !== "body" ? cls.terminalKind : inheritedTerminal;
    const blocks = Array.isArray(s.blocks)
      ? (s.blocks as unknown[])
          .map((b) =>
            typeof b === "string"
              ? b
              : (b as Record<string, string>)?.ref ??
                (b as Record<string, string>)?.name ??
                (b as Record<string, string>)?.id,
          )
          .filter((x): x is string => typeof x === "string" && x.length > 0)
      : [];
    const childArrays: unknown[][] = [];
    for (const k of ["sections", "subsections", "children"]) {
      if (Array.isArray(s[k]) && (s[k] as unknown[]).length > 0) {
        childArrays.push(s[k] as unknown[]);
      }
    }
    const isLeaf = childArrays.length === 0;
    sectionsOut.push({
      title,
      label,
      parentLabel,
      depth,
      isLeaf,
      blocks,
      terminalKind: effectiveTerminal,
    });
    if (
      effectiveTerminal !== "body" &&
      isLeaf &&
      blocks.length > MAX_TERMINAL_LEAF_BLOCKS
    ) {
      violations.push({
        chapter: chapterDir,
        criterion: "terminal-section-over-limit",
        target: label || title,
        message: `Terminal ${effectiveTerminal} section "${title}" (${label}) has ${blocks.length} blocks (limit ${MAX_TERMINAL_LEAF_BLOCKS}); sub-split into topical sections/subsections.`,
      });
    }
    for (const arr of childArrays) {
      walkSections(arr, label || parentLabel, effectiveTerminal, depth + 1, chapterDir, sectionsOut, violations);
    }
  }
}

export async function runAudit(paperDir = DEFAULT_PAPER_DIR): Promise<FullAuditReport> {
  const rootPaperTs = resolve(process.cwd(), paperDir, "quantum-observable-universe.ts");
  const paperMod = (await import(rootPaperTs)).default;
  const chaptersOut: ChapterAuditSummary[] = [];
  const violations: AuditViolation[] = [];

  for (const cRef of paperMod.chapters ?? []) {
    const chDirName: string = cRef.dir ?? cRef.uri;
    if (!chDirName) continue;
    const chFolder = resolve(process.cwd(), paperDir, chDirName);
    const chManifest = join(chFolder, `${chDirName}.ts`);
    if (!existsSync(chManifest)) continue;

    const chMod = (await import(chManifest)).default;
    const secNodes: SectionWalkNode[] = [];
    walkSections(chMod.sections ?? [], "", "body", 0, chDirName, secNodes, violations);

    // Verify section ordering on all chapters that declare terminal sections:
    // body (0) -> zadachi (1) -> complements (2), only checking top-level or in-scope sequence
    let maxStageSeen = 0;
    for (const sn of secNodes) {
      if (sn.blocks.length === 0 && !sn.isLeaf) continue;
      // In partial-slice chapters (e.g. Ch 12 where excluded physical-face / open-problems
      // may precede or follow), only check ordering among in-scope + terminal sections
      // Owner, 2026-12-14: the French and Russian sections are always the last
      // sections of every chapter, so every body section counts here, in scope
      // or not (the causal-cone section once followed them in lifting-and-descent).
      const stage = sn.terminalKind === "body" ? 0 : sn.terminalKind === "zadachi" ? 1 : 2;
      if (stage < maxStageSeen) {
        violations.push({
          chapter: chDirName,
          criterion: "terminal-section-order",
          target: sn.label || sn.title,
          message: `Section "${sn.title}" (${sn.terminalKind}) appears after a later-stage terminal section; required order is Spine -> Задачи -> Notes et remarques / Compléments.`,
        });
      }
      if (stage > maxStageSeen) maxStageSeen = stage;
    }

    if (!FRANCO_RUSSIAN_MATH_SCOPE[chDirName]) continue;

    // Load block metadata for this chapter
    interface BlockMeta {
      slug: string;
      kind: string;
      label: string;
      tags: string[];
      refs: Set<string>;
      mdSrc: string;
      sectionLabel: string;
      parentSectionLabel: string;
      terminalKind: TerminalKind;
      inScope: boolean;
      orderIdx: number;
    }

    const diskMeta = new Map<
      string,
      Omit<BlockMeta, "sectionLabel" | "parentSectionLabel" | "terminalKind" | "inScope" | "orderIdx">
    >();
    for (const f of readdirSync(chFolder)) {
      if (!f.endsWith(".ts") || f === `${chDirName}.ts`) continue;
      const slug = f.slice(0, -3);
      const tsSrc = readFileSync(join(chFolder, f), "utf8");
      const kindM = /export\s+default\s+([a-zA-Z0-9_]+)\s*\(/.exec(tsSrc);
      const kind = kindM ? kindM[1]! : "unknown";
      const lblM = /\blabel\s*:\s*["']([^"']+)["']/.exec(tsSrc);
      const label = lblM ? lblM[1]! : `unlabelled:${chDirName}/${slug}`;
      const tags = parseStringArray(tsSrc, "tags");
      const mdPath = join(chFolder, `${slug}.md`);
      const mdSrc = existsSync(mdPath) ? readFileSync(mdPath, "utf8") : "";
      const refs = new Set<string>([
        ...parseStringArray(tsSrc, "uses"),
        ...parseInterprets(tsSrc),
        ...parseOf(tsSrc),
        ...parseStringArray(tsSrc, "proofs"),
        ...parseMdBlockRefs(mdSrc),
      ]);
      refs.delete(label);
      diskMeta.set(slug, { slug, kind, label, tags, refs, mdSrc });
    }

    const orderedBlocks: BlockMeta[] = [];
    const seenSlugs = new Set<string>();
    for (const sn of secNodes) {
      for (const slug of sn.blocks) {
        if (seenSlugs.has(slug)) continue;
        const dm = diskMeta.get(slug);
        if (!dm) continue;
        seenSlugs.add(slug);
        const inScope =
          sn.terminalKind !== "body" || isSectionInScope(chDirName, sn.label, sn.parentLabel);
        orderedBlocks.push({
          ...dm,
          sectionLabel: sn.label,
          parentSectionLabel: sn.parentLabel,
          terminalKind: sn.terminalKind,
          inScope,
          orderIdx: orderedBlocks.length,
        });
      }
    }

    const isEx = (b: BlockMeta) => b.label.startsWith("ex:") || b.kind === "example";
    const isRem = (b: BlockMeta) => b.label.startsWith("rem:") || b.kind === "remark";
    const isCompanionTable = (b: BlockMeta) =>
      b.kind === "table" && (b.tags.includes("extracted-table") || /-table\d*-data$/.test(b.slug));

    const byLabel = new Map<string, BlockMeta>(orderedBlocks.map((b) => [b.label, b]));
    const inScopeEx = orderedBlocks.filter((b) => b.inScope && isEx(b));
    const inScopeRem = orderedBlocks.filter((b) => b.inScope && isRem(b));

    // Any ex:* or rem:* transitively referenced by ANY same-chapter block that remains
    // in the body (spine blocks, mid-chapter prose/diagrams/tables, or out-of-scope blocks
    // preceding terminal sections) is spine-coupled so moving terminal sinks never introduces
    // a new intra-chapter forward reference. Chapter introduction blocks sit at chapter top
    // as forward roadmaps and do not propagate body-coupling.
    const mustStayLabels = new Set<string>();
    const bodyQueue: BlockMeta[] = [];
    for (const b of orderedBlocks) {
      if (!b.inScope) {
        mustStayLabels.add(b.label);
        bodyQueue.push(b);
      } else if (!isEx(b) && !isRem(b) && !isCompanionTable(b)) {
        mustStayLabels.add(b.label);
        if (b.kind !== "introduction") bodyQueue.push(b);
      } else if (isCompanionTable(b)) {
        const sameChRefs = [...b.refs]
          .map((r) => byLabel.get(r))
          .filter((tb): tb is BlockMeta => tb !== undefined);
        const onlyTouchesInScopeExOrRem =
          sameChRefs.length > 0 && sameChRefs.every((tb) => tb.inScope && (isEx(tb) || isRem(tb)));
        if (!onlyTouchesInScopeExOrRem) {
          mustStayLabels.add(b.label);
          bodyQueue.push(b);
        }
      }
    }
    while (bodyQueue.length > 0) {
      const cur = bodyQueue.shift()!;
      if (cur.kind === "introduction") continue;
      for (const t of cur.refs) {
        const tb = byLabel.get(t);
        if (tb && !mustStayLabels.has(tb.label)) {
          mustStayLabels.add(tb.label);
          bodyQueue.push(tb);
        }
      }
    }

    const spineCoupledExSet = new Set<string>(
      inScopeEx.filter((b) => mustStayLabels.has(b.label)).map((b) => b.label),
    );
    const spineCoupledRemSet = new Set<string>(
      inScopeRem.filter((b) => mustStayLabels.has(b.label)).map((b) => b.label),
    );

    const movableEx = inScopeEx.filter((b) => !spineCoupledExSet.has(b.label));
    // A remark transitively referenced by a movable Задачи example would create a forward ref
    // if Задачи precedes Compléments; track zadachiCoupledRem separately.
    const zadachiReach = new Set<string>(movableEx.map((b) => b.label));
    const zadachiQueue: BlockMeta[] = [...movableEx];
    while (zadachiQueue.length > 0) {
      const cur = zadachiQueue.shift()!;
      for (const t of cur.refs) {
        const tb = byLabel.get(t);
        if (tb && !mustStayLabels.has(tb.label) && !zadachiReach.has(tb.label)) {
          zadachiReach.add(tb.label);
          zadachiQueue.push(tb);
        }
      }
    }
    const zadachiCoupledRemSet = new Set<string>(
      inScopeRem
        .filter((b) => !spineCoupledRemSet.has(b.label) && zadachiReach.has(b.label))
        .map((b) => b.label),
    );

    const movableRem = inScopeRem.filter(
      (b) => !spineCoupledRemSet.has(b.label) && !zadachiCoupledRemSet.has(b.label),
    );

    const midSpineSinkEx = movableEx.filter((b) => b.terminalKind !== "zadachi");
    const inZadachiEx = movableEx.filter((b) => b.terminalKind === "zadachi");
    const midSpineSinkRem = movableRem.filter((b) => b.terminalKind !== "complements");
    const inComplementsRem = movableRem.filter((b) => b.terminalKind === "complements");

    // Check blocks ALREADY placed in terminal Задачи / Compléments sections for:
    //   1. unanchored deictic sentence-1 openers
    //   2. forward references to a later ex:* / rem:* block inside terminal sections
    //      (attached companion *-table*-data blocks placed immediately after their parent
    //      ex:* / rem:* are allowed and count toward the <= 35 leaf-section block cap).
    const terminalBlocks = orderedBlocks.filter((b) => b.terminalKind !== "body");
    const terminalExOrRem = terminalBlocks.filter((b) => isEx(b) || isRem(b));
    const terminalPos = new Map<string, number>(
      terminalExOrRem.map((b) => [b.label, b.orderIdx]),
    );
    for (const tb of terminalExOrRem) {
      const d = hasDeicticWithoutBacklink(tb.mdSrc);
      if (d.bad) {
        violations.push({
          chapter: chDirName,
          criterion: "terminal-deictic-opener",
          target: tb.label,
          message: `Terminal ${tb.terminalKind} block ${tb.label} opens with an unanchored deictic without a sentence-1 ](#...) back-link: "${d.sentence.slice(0, 110)}"`,
        });
      }
      for (const target of tb.refs) {
        const tIdx = terminalPos.get(target);
        if (tIdx !== undefined && tIdx > tb.orderIdx) {
          violations.push({
            chapter: chDirName,
            criterion: "terminal-cross-order",
            target: `${tb.label} -> ${target}`,
            message: `Terminal block ${tb.label} references later terminal block ${target}; order ${target} ahead of ${tb.label}.`,
          });
        }
      }
    }

    chaptersOut.push({
      chapter: chDirName,
      scopeNote: FRANCO_RUSSIAN_MATH_SCOPE[chDirName]!.note,
      totalBlocks: orderedBlocks.length,
      inScopeBlocks: orderedBlocks.filter((b) => b.inScope).length,
      totalEx: inScopeEx.length,
      spineCoupledEx: spineCoupledExSet.size,
      movableSinkEx: movableEx.length,
      midSpineSinkEx: midSpineSinkEx.length,
      inZadachiEx: inZadachiEx.length,
      totalRem: inScopeRem.length,
      spineCoupledRem: spineCoupledRemSet.size,
      zadachiCoupledRem: zadachiCoupledRemSet.size,
      movableSinkRem: movableRem.length,
      midSpineSinkRem: midSpineSinkRem.length,
      inComplementsRem: inComplementsRem.length,
      midSpineSinkExSlugs: midSpineSinkEx.map((b) => b.slug),
      midSpineSinkRemSlugs: midSpineSinkRem.map((b) => b.slug),
    });
  }

  return {
    paperDir,
    chapters: chaptersOut,
    violations,
    totals: {
      inScopeChapters: chaptersOut.length,
      movableSinkEx: chaptersOut.reduce((a, c) => a + c.movableSinkEx, 0),
      midSpineSinkEx: chaptersOut.reduce((a, c) => a + c.midSpineSinkEx, 0),
      inZadachiEx: chaptersOut.reduce((a, c) => a + c.inZadachiEx, 0),
      movableSinkRem: chaptersOut.reduce((a, c) => a + c.movableSinkRem, 0),
      midSpineSinkRem: chaptersOut.reduce((a, c) => a + c.midSpineSinkRem, 0),
      inComplementsRem: chaptersOut.reduce((a, c) => a + c.inComplementsRem, 0),
      hardViolations: violations.length,
    },
  };
}

export function buildBaselineFromReport(report: FullAuditReport): BaselineCounts {
  const chapters: Record<string, { midSpineSinkEx: number; midSpineSinkRem: number }> = {};
  for (const c of [...report.chapters].sort((a, b) => a.chapter.localeCompare(b.chapter))) {
    if (c.midSpineSinkEx > 0 || c.midSpineSinkRem > 0) {
      chapters[c.chapter] = {
        midSpineSinkEx: c.midSpineSinkEx,
        midSpineSinkRem: c.midSpineSinkRem,
      };
    }
  }
  return {
    schema: "ega-sga-remarks-baseline/v1",
    note:
      "Draining ratchet baseline for Franco-Russian pure-mathematics chapters " +
      "(Spine -> Задачи -> Notes et remarques / Compléments). Lower via --shrink as Batches 1–4 land; never raise counts manually.",
    chapters,
  };
}

export function compareWithBaseline(
  base: BaselineCounts,
  report: FullAuditReport,
): { grown: string[]; drained: string[] } {
  const grown: string[] = [];
  const drained: string[] = [];
  for (const c of report.chapters) {
    const bEx = base.chapters[c.chapter]?.midSpineSinkEx ?? 0;
    const bRem = base.chapters[c.chapter]?.midSpineSinkRem ?? 0;
    if (c.midSpineSinkEx > bEx) {
      grown.push(`${c.chapter}  midSpineSinkEx (Задачи): ${bEx} -> ${c.midSpineSinkEx}`);
    } else if (c.midSpineSinkEx < bEx) {
      drained.push(`${c.chapter}  midSpineSinkEx (Задачи): ${bEx} -> ${c.midSpineSinkEx}`);
    }
    if (c.midSpineSinkRem > bRem) {
      grown.push(
        `${c.chapter}  midSpineSinkRem (Notes et remarques / Compléments): ${bRem} -> ${c.midSpineSinkRem}`,
      );
    } else if (c.midSpineSinkRem < bRem) {
      drained.push(
        `${c.chapter}  midSpineSinkRem (Notes et remarques / Compléments): ${bRem} -> ${c.midSpineSinkRem}`,
      );
    }
  }
  return { grown, drained };
}

export function shrinkBaseline(base: BaselineCounts, report: FullAuditReport): BaselineCounts {
  const liveMap = new Map(report.chapters.map((c) => [c.chapter, c]));
  const chapters: Record<string, { midSpineSinkEx: number; midSpineSinkRem: number }> = {};
  for (const ch of Object.keys(base.chapters).sort()) {
    const b = base.chapters[ch]!;
    const l = liveMap.get(ch);
    const ex = Math.min(b.midSpineSinkEx, l?.midSpineSinkEx ?? 0);
    const rem = Math.min(b.midSpineSinkRem, l?.midSpineSinkRem ?? 0);
    if (ex > 0 || rem > 0) chapters[ch] = { midSpineSinkEx: ex, midSpineSinkRem: rem };
  }
  return { schema: "ega-sga-remarks-baseline/v1", note: base.note, chapters };
}

if (import.meta.main) {
  const args = process.argv.slice(2);
  const jsonMode = args.includes("--json");
  const initMode = args.includes("--init");
  const shrinkMode = args.includes("--shrink");
  const strictMode = args.includes("--strict");
  const quietMode = args.includes("--quiet");
  const paperDir =
    args.find((a) => !a.startsWith("--")) ?? DEFAULT_PAPER_DIR;
  const baselinePath = resolve(process.cwd(), DEFAULT_BASELINE_PATH);

  const report = await runAudit(paperDir);

  if (initMode) {
    if (existsSync(baselinePath)) {
      console.error(`ega-sga-remarks-audit: ${DEFAULT_BASELINE_PATH} already exists (use --shrink).`);
      process.exit(2);
    }
    const fresh = buildBaselineFromReport(report);
    writeFileSync(baselinePath, JSON.stringify(fresh, null, 2) + "\n", "utf8");
    console.log(
      `ega-sga-remarks-audit: initialized ${DEFAULT_BASELINE_PATH} (${Object.keys(fresh.chapters).length} in-scope chapters with pending relocations).`,
    );
    process.exit(0);
  }

  const base: BaselineCounts = existsSync(baselinePath)
    ? JSON.parse(readFileSync(baselinePath, "utf8"))
    : { schema: "ega-sga-remarks-baseline/v1", note: "", chapters: {} };

  if (shrinkMode) {
    const shrunk = shrinkBaseline(base, report);
    writeFileSync(baselinePath, JSON.stringify(shrunk, null, 2) + "\n", "utf8");
    console.log(
      `ega-sga-remarks-audit: shrunk ${DEFAULT_BASELINE_PATH} -> midSpineSinkEx=${report.totals.midSpineSinkEx}, midSpineSinkRem=${report.totals.midSpineSinkRem}.`,
    );
    process.exit(report.violations.length > 0 ? 1 : 0);
  }

  const cmp = compareWithBaseline(base, report);

  if (jsonMode) {
    console.log(JSON.stringify({ ...report, ratchet: cmp }, null, 2));
  } else {
    if (!quietMode) {
      console.log(
        "Chapter".padEnd(35) +
          "InScope".padStart(8) +
          "Ex->Задачи".padStart(12) +
          "Rem->Compl".padStart(12) +
          "  Scope",
      );
      console.log("-".repeat(105));
      for (const c of report.chapters) {
        console.log(
          c.chapter.padEnd(35) +
            String(c.inScopeBlocks).padStart(8) +
            `${c.midSpineSinkEx}/${c.movableSinkEx}`.padStart(12) +
            `${c.midSpineSinkRem}/${c.movableSinkRem}`.padStart(12) +
            `  ${c.scopeNote}`,
        );
      }
      console.log("-".repeat(105));
      for (const v of report.violations) {
        console.log(`VIOLATION [${v.criterion}] ${v.chapter} (${v.target}): ${v.message}`);
      }
      for (const g of cmp.grown) console.log(`GROWN   ${g}`);
      for (const d of cmp.drained) console.log(`DRAINED ${d} (run --shrink to lock in)`);
    }
    console.log(
      `ega-sga-remarks-audit: ${report.totals.inScopeChapters} pure-math chapter(s); ` +
        `pending Задачи ex=${report.totals.midSpineSinkEx}/${report.totals.movableSinkEx}, ` +
        `pending Compléments rem=${report.totals.midSpineSinkRem}/${report.totals.movableSinkRem}; ` +
        `hardViolations=${report.totals.hardViolations}, grown=${cmp.grown.length}, drained=${cmp.drained.length}`,
    );
  }

  const failed =
    report.violations.length > 0 ||
    cmp.grown.length > 0 ||
    (strictMode && (report.totals.midSpineSinkEx > 0 || report.totals.midSpineSinkRem > 0));
  process.exit(failed ? 1 : 0);
}
