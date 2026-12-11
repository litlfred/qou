import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-11",
      body: "The Lean reads the eigenvalue hypothesis on highest-weight vectors: $FE$ kills the highest-weight vector of $V_j$, so $FE + \\phi(K, K^{-1})$ acts there by $\\phi(\\mu_j)$, with $\\mu_j$ the $K$-eigenvalue. Uniqueness then reduces to a Laurent polynomial that vanishes at the infinitely many distinct points $\\mu_j$ ($q$ not a root of unity) being zero. The representation theory linking an irrep's eigenvalue to its highest-weight vector is in the prose, not in Lean. Bean qou-n2un.",
    },
  ],
  label: "prop:q-casimir-unique",
  title: "Uniqueness of the $q$-Casimir element",
  lean: { ref: "qou:QOU.QCasimir.unique",
    validation: "not_checked",
  },
  uses: ["prop:q-casimir-exists"],
  proofs: ["prf:q-casimir-unique"],
  tags: ["uniqueness", "casimir", "central-element"],
});
