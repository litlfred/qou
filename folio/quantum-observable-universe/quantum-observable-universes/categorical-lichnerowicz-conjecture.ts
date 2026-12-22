import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-lichnerowicz",
  title:
    "Categorical Lichnerowicz conjecture: $\\Delta_\\nabla^q = \\mathfrak{D}_\\nabla^2 - c(R^q_\\nabla)$",
  uses: [
    "prop:module-connection-twist",
    "prop:dirac-square-spin-factor",
    "rem:categorical-lichnerowicz-reduction",
    "def:categorical-dirac-operator",
    "def:q-hodge-star",
    "def:categorical-instanton",
    "ex:categorical-reeb-brings",
    "prop:categorical-dq-squared-curvature",
    "prop:podles-spinor-curvature-trace",
  ],
  cites: ["lichnerowicz1963", "mesland-rennie2024"],
  tracking: ["qou-vr0o"],
  tags: ["lichnerowicz", "weitzenbock", "q-laplacian", "categorical-dirac", "spin-geometry"],
  authorNotes: [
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
