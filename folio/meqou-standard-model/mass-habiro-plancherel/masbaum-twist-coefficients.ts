import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:masbaum-twist-coefficients",
  title: "Masbaum's twist coefficients solve the node evaluation system, uniquely",
  lean: { ref: "qou:QCalculus.MasbaumTwist.masbaum_theorem_3_2",
    validation: "not_checked",
  },
  cites: ["masbaum2003", "bhmv1992"],
  proofs: ["prf:masbaum-twist-coefficients"],
  tags: ["twist-knot", "habiro", "newton-interpolation", "divided-differences", "quantum-integer", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/MasbaumTwistCoefficients.lean, no sorry and no axiom. The statement is masbaum_theorem_3_2 (named by lean.ref): part 1 is masbaum_coeff_eval, part 2 is masbaum_coeff_unique. The proof steps are sum_newton_eq_lagrange, sum_newton_node, newton_eval, newton_unique (Newton interpolation on nodes whose differences are units), node_sub and node_sub_isUnit (node differences), nodeQ_self and nodeQ_mul (node products), qfact_mul, and coeff_eq_dividedDiff. The module works over a commutative ring in which every {n}, n ≥ 1, is a unit; isUnit_br_of_forall_pow_ne_one gives this over a field when A is not a root of unity. Parts 3 to 5 are in the module of the next note." },
    { kind: "status", date: "2026-12-27", body: "Issue #20697, bean qou-mstw. Parts 3 to 5: module HeckeTemperleyLieb.MasbaumTwistMeridian (namespace QOU.HeckeTemperleyLieb.MasbaumMeridian), over the same commutative ring, no sorry. The loop is meridian, its defining property is cap_hopfK; the curl is curl; the twist is twist (twist_val gives it as a multiple of fullTwist). Part 3: meridian_mul_jw and twist_mul_jw. Part 4: omega_mul_jw. Part 5: omega_unique. In the Lean n + 1 is the number of strands." },
  ],
});
