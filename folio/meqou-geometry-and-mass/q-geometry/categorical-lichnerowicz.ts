import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2026-12-14", body: "Restated with the curvature-endomorphism hypothesis C = −c(R_q) in place of C = ¼Sc_q, following the conjecture (owner card 2026-12-14, \"Curvature endomorphism form\"). The Lean theorem now takes cR in the algebra and needs no Invertible 4. Old wording in fsh-guts superseded-wording/2026-12-14-lichnerowicz-curvature-endomorphism." },
    { kind: "status", date: "2026-12-11", body: "Merged into conj:categorical-lichnerowicz as its reduction (owner card 2026-12-11, \"Merge into the conjecture; reduction as remark (Recommended)\"). As a proposition its conclusion was the substitution of hypothesis 2 into hypothesis 1, so it carried no content of its own; it now records the reduction of the conjecture to the two identities." },
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-07: QOU.CategoricalLichnerowicz.categorical_lichnerowicz now takes the two identities as theorem hypotheses, matching the conditional statement, and proves both conclusions.) The Lean declaration qDirac rewrites with the Weitzenböck and Cartan--Clifford identities, which are fields of its input structure; the identity $\\Delta_\\nabla^q = \\mathfrak{D}_\\nabla^2 + \\tfrac14\\mathrm{Sc}_q$ and the vanishing of $\\mathrm{Sc}_q$ on the Bring background are not derived." },
    { kind: "caveat", date: "2026-12-07", body: "Owner ruling 2026-12-07 (issue #12793, Dolbeault--Dirac reading): the earlier claim that $\\mathrm{Sc}_q = 0$ on the Bring background is withdrawn for the hyperbolic metric ($R = -2$). The algebraic steps of the Dolbeault reading (block-diagonal square, Clifford relation, the Kähler identity in complex dimension one, integration by parts from a closed trace) are proved in Lean in QOU.Lichnerowicz.DolbeaultDirac; the Chern-connection and closed-trace inputs are hypotheses." },
  ],
  label: "rem:categorical-lichnerowicz-reduction",
  renamedFrom: ["prop:categorical-lichnerowicz"],
  interprets: "conj:categorical-lichnerowicz",
  title:
    "Reduction of the categorical Lichnerowicz conjecture to a $q$-Weitzenböck identity",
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
    "prop:reeb-clifford-weitzenbock",
    "meqou-foundations:def:categorical-dirac-operator",
    "meqou-foundations:rem:hodge-laplacian-relation",
    "meqou-foundations:rem:q-laplacian-expansion",
    "meqou-foundations:def:q-hodge-star",
    "meqou-foundations:def:categorical-instanton",
    "meqou-foundations:conj:categorical-reeb-exists",
    "meqou-foundations:ex:categorical-reeb-brings",
    "meqou-foundations:prop:reeb-u1-chart-swap",
  ],
  cites: [
    "lichnerowicz1963",
    "woronowicz1989",
    "mesland-rennie2024",
  ],
  lean: {
    ref: "qou:QOU.CategoricalLichnerowicz.categorical_lichnerowicz",
    validation: "not_checked",
  },
});
