import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:mass-tower-coefficient-stratification",
  proofs: ["prf:mass-tower-coefficient-stratification-sketch"],
  renamedFrom: ["prop:mass-tower-coefficient-stratification"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Open conjecture; the work to prove, refute or narrow it is tracked by bean qou-g1do." },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:unified-curvature-rank-mass-formula` (owner: propagation runs both ways). Flip back when `conj:unified-curvature-rank-mass-formula` is proved." },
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
