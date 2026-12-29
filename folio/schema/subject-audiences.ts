/**
 * Declarative subject-matter audience registry for all papers and chapters in
 * `folio/`.
 *
 * Published narrative blocks speak in the author's voice to the reader
 * determined by the subject matter (`Paper -> Chapter -> Section -> Block`),
 * never as an agent addressing the author, editor, or coder.
 *
 * Once `cat-harness-tools#2556` is pinned, container `audience` arrays may also
 * be authored inline on `paper()`, `chapterRef()`, `chapter()`, and `section()`;
 * `resolveBlockSubjectAudience` reads inline `.ts` `audience` declarations first
 * and falls back to this subject-matter map so every narrative block in the
 * repository resolves a deterministic audience today.
 */
import { existsSync, readFileSync } from "node:fs";
import { basename, dirname, join } from "node:path";

export type CanonicalAudienceId =
  | "mathematician"
  | "physicist"
  | "digital-health-technician"
  | "clinical-practitioner"
  | "scientific-visualization-user"
  | "software-engineer";

export interface SubjectAudienceContract {
  id: string;
  title: string;
  domain: string;
  allowSecondPerson: boolean;
  allowCodeMechanics: boolean;
  disallowedRegisterRe?: RegExp;
}

export const SUBJECT_AUDIENCE_CONTRACTS: Readonly<Record<string, SubjectAudienceContract>> = {
  mathematician: {
    id: "mathematician",
    title: "Mathematician",
    domain: "mathematics",
    allowSecondPerson: false,
    allowCodeMechanics: false,
    disallowedRegisterRe:
      /\b(?:FHIR\s+resource|HL7\s+v2|ICD-11\s+code|REST\s+endpoint|JSON\s+payload|click\s+the\s+button|run\s+the\s+CLI)\b/i,
  },
  physicist: {
    id: "physicist",
    title: "Physicist",
    domain: "physics",
    allowSecondPerson: false,
    allowCodeMechanics: false,
    disallowedRegisterRe:
      /\b(?:FHIR\s+resource|HL7\s+v2|REST\s+endpoint|JSON\s+payload|click\s+the\s+button|run\s+the\s+CLI)\b/i,
  },
  "digital-health-technician": {
    id: "digital-health-technician",
    title: "Digital Health Technician",
    domain: "digital-health",
    allowSecondPerson: true,
    allowCodeMechanics: false,
    disallowedRegisterRe:
      /\b(?:sorry-free|Mathlib|lake\s+build|Gröbner[-–]Shirshov|monoidal\s+functor|codimension-\d+\s+skein)\b/i,
  },
  "clinical-practitioner": {
    id: "clinical-practitioner",
    title: "Clinical Practitioner",
    domain: "clinical-care",
    allowSecondPerson: true,
    allowCodeMechanics: false,
    disallowedRegisterRe:
      /\b(?:JSON\s+schema|Zod\s+validator|TypeScript\s+compiler|git\s+rebase|pull\s+request|CI\s+runner)\b/i,
  },
  "scientific-visualization-user": {
    id: "scientific-visualization-user",
    title: "Scientific Visualization User",
    domain: "scientific-visualization",
    allowSecondPerson: true,
    allowCodeMechanics: false,
  },
  "software-engineer": {
    id: "software-engineer",
    title: "Software & Formalization Engineer",
    domain: "software-engineering",
    allowSecondPerson: true,
    allowCodeMechanics: true,
  },
};

/** Default subject-matter audience per paper directory under `folio/`. */
export const PAPER_SUBJECT_AUDIENCES: Readonly<Record<string, readonly CanonicalAudienceId[]>> = {
  "quantum-observable-universe": ["mathematician"],
  "speculative-open-problems": ["mathematician"],
  "unital-groebner-bases": ["mathematician"],
  "leitner2005-formal-groups": ["mathematician"],
  "fred2005-formal-groups": ["mathematician"],
  visualizer: ["scientific-visualization-user"],
};

/**
 * Per-chapter subject-matter audience overrides within
 * `folio/quantum-observable-universe/`.
 *
 * Pure categorical/algebraic/topological/number-theoretic chapters address
 * `mathematician`; empirical comparison, nuclear/particle phenomenology,
 * chemical, continuum, and measurement chapters address `physicist` (or joint
 * `["mathematician", "physicist"]` at bridge chapters); formalisation and
 * computational-contract appendices address `software-engineer` (`code-by-design`).
 */
export const QOU_CHAPTER_SUBJECT_AUDIENCES: Readonly<Record<string, readonly CanonicalAudienceId[]>> = {
  introduction: ["mathematician", "physicist"],
  "authors-note": ["mathematician", "physicist"],
  // Part I: Foundations (pure mathematical model)
  "quantum-universes": ["mathematician"],
  "quantum-observable-universes": ["mathematician"],
  "models-of-qous": ["mathematician", "physicist"],
  "lifting-and-descent": ["mathematician"],
  // Part II: Structural Mechanics
  "braids-and-knots": ["mathematician"],
  "brings-surface": ["mathematician"],
  "knots-particles-confinement": ["mathematician", "physicist"],
  "eightfold-way": ["mathematician", "physicist"],
  "mass-endomorphism": ["mathematician"],
  "climax-volume-mass": ["mathematician"],
  "information": ["mathematician"],
  "computation": ["mathematician"],
  "mass-theory": ["mathematician", "physicist"],
  "nuclear-interactions": ["physicist", "mathematician"],
  "gravity-spacetime": ["physicist", "mathematician"],
  // Part III: Physical Realization (empirical comparison boundary & chemistry)
  "predicted-spectra": ["physicist"],
  observations: ["physicist"],
  "molecular-construction": ["physicist"],
  "organic-chemistry": ["physicist"],
  // Part IV: Dynamics, Information, Emergence
  "fluid-dynamics": ["physicist", "mathematician"],
  "stochastic-mechanics": ["physicist", "mathematician"],
  "information-theory": ["mathematician"],
  "measurement-observation": ["physicist", "mathematician"],
  "q-geometric-langlands": ["mathematician"],
  // Back matter (Annexes A–F)
  "appendix-knot-periodic-table": ["mathematician", "physicist"],
  "appendix-mass-binding-algorithms": ["software-engineer"],
  "appendix-standard-model": ["physicist"],
  "appendix-surreals": ["mathematician"],
  "appendix-formalisation-notes": ["software-engineer"],
  "appendix-classical-results": ["mathematician"],
  notation: ["mathematician", "physicist"],
};

function parseAudienceArray(tsSrc: string): string[] | undefined {
  const m = /\baudience\s*:\s*\[([^\]]*)\]/.exec(tsSrc);
  if (!m) return undefined;
  const out: string[] = [];
  for (const sm of m[1]!.matchAll(/["']([^"']+)["']/g)) {
    if (sm[1]!.trim()) out.push(sm[1]!.trim());
  }
  return out.length > 0 ? out : undefined;
}

/**
 * Resolve the subject-matter audience for any narrative block path under `folio/`.
 */
export function resolveBlockSubjectAudience(mdOrTsPath: string): string[] {
  const tsPath = mdOrTsPath.replace(/\.(?:md|lean)$/, ".ts");
  if (existsSync(tsPath)) {
    const own = parseAudienceArray(readFileSync(tsPath, "utf8"));
    if (own) return own;
  }
  const dir1 = dirname(tsPath);
  const chName = basename(dir1);
  const chTs = join(dir1, `${chName}.ts`);
  if (existsSync(chTs) && chTs !== tsPath) {
    const chAud = parseAudienceArray(readFileSync(chTs, "utf8"));
    if (chAud) return chAud;
  }
  const norm = mdOrTsPath.replace(/\\/g, "/");
  const folioIdx = norm.lastIndexOf("/folio/");
  const rel = folioIdx >= 0 ? norm.slice(folioIdx + "/folio/".length) : norm.replace(/^folio\//, "");
  const segs = rel.split("/").filter(Boolean);
  const paperDir = segs[0] ?? "";
  const chapterDir = segs[1] ?? "";
  if (paperDir === "quantum-observable-universe" && QOU_CHAPTER_SUBJECT_AUDIENCES[chapterDir]) {
    return [...QOU_CHAPTER_SUBJECT_AUDIENCES[chapterDir]!];
  }
  if (PAPER_SUBJECT_AUDIENCES[paperDir]) {
    return [...PAPER_SUBJECT_AUDIENCES[paperDir]!];
  }
  return ["mathematician"];
}
