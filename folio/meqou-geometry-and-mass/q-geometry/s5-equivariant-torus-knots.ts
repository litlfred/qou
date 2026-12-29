import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s5-equivariant-torus-knots",
  lean: { ref: "qou:QOU.s5_torus_knot_tests", validation: "not_checked" },
  title: "$S_5$-equivariant torus-knot embeddings: the $\\mathbb{Z}_s$ and monodromy tests",
  tags: ["torus-knot", "symmetry", "s5", "equivariant", "leptons"],
  uses: [
    "meqou-foundations:def:brings-surface",
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration s5_has_order_iff proves that for odd $s \\geq 3$ the group $S_5$ has an element of order $s$ if and only if $s \\in \\{3, 5\\}$, and s5_has_order_two_mul_iff gives the monodromy test; that an equivariant embedding of $T_{2,s}$ into $\\Sigma$ exists exactly when $\\mathrm{Aut}(\\Sigma)$ has an element of the corresponding order is not formalised.",
    },
  ],
});
