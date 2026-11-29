import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mass-tower-coefficient-stratification",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration mass_tower_coefficient_stratification proves only that every mass-tower term has stratum depth at most $4$; that each $\\alpha_k$ is a Plancherel-weighted projection onto $\\Lambda_k$ is not formalised. The statement is conditional on conj:unified-curvature-rank-mass-formula, which is not class-axiomatised; uniqueness of each $\\alpha_k$ is not claimed." },
  ],
  title:
    "Mass-tower coefficients $(\\lambda_V, \\lambda_S, \\lambda_{\\mathrm{pair}}, \\alpha_k)$ as Wedderburn-block projections",
  lean: {
    ref: "qou:QOU.BraidKnot.mass_tower_coefficient_stratification",
    validation: "not_checked",
  },
  uses: [
    "conj:unified-curvature-rank-mass-formula",
    "prop:knot-factor-spectral-form",
    "prop:plancherel-weight-boundedness",
  ],
  tags: [
    "mass-tower",
    "bethe-weizsacker",
    "lambda-V",
    "lambda-S",
    "lambda-pair",
    "alpha-k",
    "wedderburn",
    "stratification",
    "coordination",
  ],
});
