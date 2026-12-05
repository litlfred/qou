import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-where-analysis-enters",
  title: "Where analysis enters the continuation of the zeta function",
  interprets: "conj:classical-riemann-hypothesis",
  uses: [
    "conj:classical-riemann-hypothesis",
  ],
  lean: {
    ref: "qou:QOU.Transcendental.Zeta.ContinuationBoundary.ContinuationInputs.continuation",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Owner question (thread \"Map algebraic routes into RH\", 2026-12-04): do we need analysis for analytic continuation, and exactly where? Owner picked all three follow-ups; this is the analysis-boundary one. The analytic inputs are the fields of ContinuationInputs; standardInputs fills them from Mathlib. Sorry-free." },
    { kind: "status", date: "2026-12-04", body: "Owner picked both archimedean reductions (Carlson and Tate local factors). Carlson paragraph added: CarlsonReduction.lean, with CarlsonTheorem cited and ZetaCarlsonType named. The naive form (zeta(-s) of exponential type) is false: not_exp_type_zeta_neg." },
    { kind: "status", date: "2026-12-04", body: "Carlson's theorem is now proved (CarlsonTheorem.lean, from Mathlib Phragmen-Lindelof), so CarlsonTheorem is a theorem, not a cited class. ZetaCarlsonType stays named: it needs a vertical-line growth bound for zeta on Re s >= 1, which Mathlib lacks." },
    { kind: "status", date: "2026-12-04", body: "ZetaCarlsonType is now proved (ZetaGrowth.lean, zetaCarlsonType, type pi/2 + 1): Abel summation bound for zeta on Re w >= 1 (Mathlib LSeries_eq_mul_integral') plus the functional equation; the disc |s| <= 1 by compactness. The Carlson reduction is unconditional: zeta_neg_eq_of_interpolation'. Sorry-free, no axioms. RH stays open." },
  ],
  cites: ["hasse1930", "sondow1994", "carlson1914", "boas1954"],
  tags: ["riemann-hypothesis", "analytic-continuation", "hasse-series", "non-analytic"],
});
