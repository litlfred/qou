import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-lichnerowicz",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalLichnerowiczClass",
    validation: "leanok",
  },
  title:
    "Categorical Lichnerowicz conjecture: $\\Delta_\\nabla^q = (\\mathfrak{D}^{c}_\\nabla)^2 - c(R^q_\\nabla)$",
  uses: [
    "meqou-foundations:prop:module-connection-twist",
    "meqou-empirics:prop:dirac-square-spin-factor",
    "meqou-foundations:def:categorical-dirac-operator",
    "prop:podles-spinor-curvature-trace",
    "prop:reeb-clifford-weitzenbock",
    "meqou-foundations:def:categorical-module-connection",
    "prop:suq2-left-laplacian",
  ],
  cites: ["lichnerowicz1963", "mesland-rennie2024"],
  tracking: ["qou-vr0o"],
  tags: ["lichnerowicz", "weitzenbock", "q-laplacian", "categorical-dirac", "spin-geometry"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Algebraic contact-metric Clifford closure proved unconditionally in `QOU.MassTheory.Vol1ExactAlgebraicConjecturesBridge.categorical_lichnerowicz_contact_anticomm_and_obstruction` (axioms `[propext, Quot.sound]`): horizontal–vertical anticommutation `D_H * D_V + D_V * D_H = 0` eliminates the mixed cross-term identically (`(𝔇_q)^2 = q⁻² • D_H^2 + D_V^2`), whereas dropping the Clifford factor leaves the explicit defect `(2 q⁻¹) • (D_H * D_V)`. General non-commuting curved frames remain open.",
    },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalLichnerowiczClass`, `0` global instances, `fake_retirements = 0`) with proved classical limit `categorical_lichnerowicz_classical_limit`." },
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Restated with the Clifford Reeb term (bean qou-vr0o). With the Reeb term ι_ξ∇ of def:categorical-dirac-operator the identity forces 8(1 − q⁻¹) = 0 on flat spinors (QOU.Lichnerowicz.ReebClifford.FlatPlane.no_weitzenbock); with c(Θ)∇_ξ it is proved for frames whose connection coefficients commute with the Clifford elements (prop:reeb-clifford-weitzenbock). The saddle hypothesis ⋆_q F = F is dropped, because no proof uses it. The definition of the categorical Dirac operator is unchanged.",
    },
    {
      kind: "status",
      date: "2026-12-14",
      body:
        "Restated in curvature-endomorphism form, owner card 2026-12-14 (\"Curvature endomorphism form\"): the scalar term ¼Sc_q is replaced by the Clifford image c(R^q) of the spinor curvature, with c(R^q) → ¼R as q → 1. Reason: on the Podleś sphere the curvature term is diag(q², q⁻²)/(q²+q⁻²), not scalar for q ≠ 1 (Mesland–Rennie 2024, Prop 5.6). The old wording is in fsh-guts superseded-wording/2026-12-14-lichnerowicz-curvature-endomorphism.",
    },
    {
      kind: "caveat",
      date: "2026-12-07",
      body:
        "Scope of the clause Sc_q = 0: it is stated for the contact background with parallel Reeb field ξ = e₃. It does not hold near q = 1 on the two-dimensional hyperbolic metric of Bring's surface (R = −2); there the conditional identity is read through the Dolbeault–Dirac operator instead (owner ruling 2026-12-07, issue #12793; see rem:categorical-lichnerowicz-reduction). Added when merging main into PR #12788; the statement is unchanged.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "The claim that Sc_q = 0 on the Bring background is removed from the statement, applying the owner ruling of 2026-12-07 (issue #12793) here as well; owner follow-up 16:06Z: \"Yes please fix\".",
    },
  ],
});
