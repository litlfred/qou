import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-q-ext-deriv-exists",
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "The Lean declaration QOU.CategoricalQExtDeriv.exists_universal proves, for every bundled CategoricalQExtDeriv (with $\\pi_V$ idempotent, a field of the structure), that $d_q = q^{-1}d + (1-q^{-1})\\pi_V \\circ d$ satisfies conditions (1) and (2): $\\pi_H \\circ d_q = q^{-1}\\pi_H \\circ d$ and $\\pi_V \\circ d_q = \\pi_V \\circ d$. The morphisms $d$ and $\\pi_V$ remain parameters: $\\pi_V = \\Theta_A \\wedge \\iota_\\xi$ and the graded pieces $\\Omega^k(A)$ are not constructed, so $d$ and $d_q$ are formalised as endomorphisms of one object." },
  ],
  title: "Existence of the categorical $q$-exterior derivative",
  lean: { ref: "qou:QOU.CategoricalQExtDeriv.exists_universal",
    validation: "not_checked",
  },
  uses: ["def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-q-ext-deriv-exists"],
  tags: ["existence", "q-ext-deriv", "q-deformed"],
});
