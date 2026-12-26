import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:masbaum-twist-coefficients",
  title: "Masbaum's twist coefficients solve the node evaluation system, uniquely",
  lean: { ref: "qou:QCalculus.MasbaumTwist.masbaum_theorem_3_2",
    validation: "not_checked",
  },
  cites: ["masbaum2003", "bhmv1995"],
  proofs: ["prf:masbaum-twist-coefficients"],
  tags: ["twist-knot", "habiro", "newton-interpolation", "divided-differences", "quantum-integer", "field"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/MasbaumTwistCoefficients.lean, no sorry and no axiom. The statement is masbaum_theorem_3_2 (named by lean.ref): part 1 is masbaum_coeff_eval, part 2 is masbaum_coeff_unique. The proof steps are sum_newton_eq_lagrange, sum_newton_node, newton_eval, newton_unique (Newton interpolation on any distinct nodes), node_sub and node_injective (node differences), nodeQ_self and nodeQ_mul (node products), qfact_mul, and coeff_eq_dividedDiff. The module works over a Field and divides (field_simp), as stated here; a ring-first rewrite would fall under the strangler ratchets. The skein-theoretic input of Masbaum's Theorem 3.2 (that $\\omega^p$ takes the value $\\mu_{2m}^p$ at $\\lambda_{2m}$) is cited, not formalised." },
  ],
});
