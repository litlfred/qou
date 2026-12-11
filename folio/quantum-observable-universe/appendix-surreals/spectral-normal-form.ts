import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:spectral-normal-form",
  title:
    "Spectral gap closure and singularity formation as $q \\to 1$ read from normal-form exponents",
  lean: { ref: "qou:QOU.Observations.SpectralNormalForm", validation: "stub" },
  tags: [
    "tier:P",
    "surreal-numbers",
    "spectral-gap",
    "conway-normal-form",
    "leading-exponent",
    "singularity",
    "q-deformation",
    "open-problem",
  ],
  uses: [
    "rem:conway-normal-form",
    "conj:classical-limit-stpart",
  ],
  cites: [
    "conway1976",
    "berarducci-mantova2018",
  ],
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body:
        "**Audit 2026-11-28 (chunk S): parts 2–4 false under the block's own hypotheses.** Eigenvalues of a matrix with entries rational in $\\varepsilon$ are algebraic, not rational ($[[0,1],[\\varepsilon,0]]$ has $\\pm\\varepsilon^{1/2}$). By Newton–Puiseux they are Puiseux series, so $\\mathrm{ord}_\\omega \\in \\mathbb{Q}$ always and the transfinite / faster-than-polynomial branches are empty. Item 1 is a definition. See docs/audits/2026-11-28-conjecture-audit-S.md.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Original wording: \"Rational-function arithmetic in Lean at $q = 1 + \\varepsilon$ (partial; via specialising `Polynomial (R_q)` at surreal values)\"; \"algebraic case mostly tractable with current Lean + surreal infrastructure. Transcendental case requires Berarducci–Mantova in Lean.\"" },
  ],
});
