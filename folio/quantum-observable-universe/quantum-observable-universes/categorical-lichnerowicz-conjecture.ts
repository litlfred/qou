import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-lichnerowicz",
  title:
    "Categorical Lichnerowicz conjecture: $\\Delta_\\nabla^q = \\mathfrak{D}_\\nabla^2 + \\tfrac{1}{4}\\,\\mathrm{Sc}_q$",
  uses: [
    "rem:categorical-lichnerowicz-reduction",
    "def:categorical-dirac-operator",
    "def:q-hodge-star",
    "def:categorical-instanton",
    "ex:categorical-reeb-brings",
    "conj:categorical-dq-squared-curvature",
  ],
  cites: ["lichnerowicz1963"],
  tags: ["lichnerowicz", "weitzenbock", "q-laplacian", "categorical-dirac", "spin-geometry"],
  authorNotes: [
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
