import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Kind changed proposition -> remark (owner card 2026-12-11, \"Apply all\"): the result substitutes one hypothesis (the curvature term is Sc_q/4 on the saddle) into another (the q-Weitzenboeck identity), so it is a remark on the conditional form of conj:categorical-lichnerowicz, not a proposition. The Lean categorical_lichnerowicz is unchanged. The former proof block is now the remark rem:categorical-lichnerowicz-argument.",
    },
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-07: QOU.CategoricalLichnerowicz.categorical_lichnerowicz now takes the two identities as theorem hypotheses, matching the conditional statement, and proves both conclusions.) The Lean declaration qDirac rewrites with the Weitzenböck and Cartan--Clifford identities, which are fields of its input structure; the identity $\\Delta_\\nabla^q = \\mathfrak{D}_\\nabla^2 + \\tfrac14\\mathrm{Sc}_q$ and the vanishing of $\\mathrm{Sc}_q$ on the Bring background are not derived." },
    { kind: "caveat", date: "2026-12-07", body: "Owner ruling 2026-12-07 (issue #12793, Dolbeault--Dirac reading): the earlier claim that $\\mathrm{Sc}_q = 0$ on the Bring background is withdrawn for the hyperbolic metric ($R = -2$). The algebraic steps of the Dolbeault reading (block-diagonal square, Clifford relation, the Kähler identity in complex dimension one, integration by parts from a closed trace) are proved in Lean in QOU.Lichnerowicz.DolbeaultDirac; the Chern-connection and closed-trace inputs are hypotheses." },
  ],
  label: "rem:categorical-lichnerowicz",
  renamedFrom: ["prop:categorical-lichnerowicz"],
  interprets: "conj:categorical-lichnerowicz",
  title:
    "Conditional form of the categorical Lichnerowicz identity",
  tags: [
    "lichnerowicz",
    "weitzenbock",
    "q-laplacian",
    "categorical-dirac",
    "spin-geometry",
    "self-duality",
    "clifford",
  ],
  uses: [
    "conj:categorical-lichnerowicz",
    "def:categorical-dirac-operator",
    "rem:hodge-laplacian-relation",
    "rem:q-laplacian-expansion",
    "def:q-hodge-star",
    "def:categorical-instanton",
    "conj:categorical-reeb-exists",
    "ex:categorical-reeb-brings",
    "prop:reeb-u1-chart-swap",
  ],
  cites: [
    "lichnerowicz1963",
    "woronowicz1989",
  ],
  lean: {
    ref: "qou:QOU.CategoricalLichnerowicz.categorical_lichnerowicz",
    validation: "not_checked",
  },
});
