import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "(Resolved 2026-12-07: QOU.CategoricalQExtDerivUnique.categorical_q_ext_deriv_unique now proves the characterisation by the two component conditions, over any commutative ring.) The Lean declaration `QOU.CategoricalQExtDeriv.unique_universal` proves, for every bundled CategoricalQExtDeriv (with $\\pi_V$ idempotent, a field of the structure), that $d_q$ is the unique morphism satisfying conditions (1) and (2), which prescribe the horizontal and vertical parts of its output; `QOU.CategoricalQExtDeriv.universal_iff` gives the iff form. The morphisms $d$ and $\\pi_V$ remain parameters: $\\pi_V = \\Theta_A \\wedge \\iota_\\xi$ and the graded pieces $\\Omega^k(A)$ are not constructed, so $d$ and $d_q$ are formalised as endomorphisms of one object." },
  ],
  label: "prop:categorical-q-ext-deriv-unique",
  title: "Uniqueness of the categorical $q$-exterior derivative",
  lean: { ref: "qou:QOU.CategoricalQExtDerivUnique.categorical_q_ext_deriv_unique",
    validation: "not_checked",
  },
  uses: ["prop:categorical-q-ext-deriv-exists", "def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-q-ext-deriv-unique"],
  tags: ["uniqueness", "q-ext-deriv"],
});
