import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-logarithm-exists",
  renamedFrom: ["conj:q-logarithm-exists"],
  title: "Existence and uniqueness of the $q$-logarithm as the inverse series of $\\exp_q$",
  lean: { ref: "qou:QOU.QLogarithm.log_exists_unique",
    validation: "not_checked",
  },
  uses: [
    "def:q-logarithm",
    "prop:q-exponential-exists",
  ],
  proofs: ["prf:q-logarithm-exists"],
  tags: ["existence", "q-logarithm", "primitive", "hopf-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved in ring-first Lean and restored to a proposition (owner card 2026-12-15, option A \"Prove all four, restore propositions\"; issue #14544; bean qou-6o9r). The Lean works over a commutative ring R with a unit q and the q-exponential given by its divided-power coefficients, coeff n E * [n]_q! = 1, so no fraction appears: log_exists_unique (existence and uniqueness of l with E(l) = 1 + y), log_exp (l(E - 1) = x), log_coeff_two_three (the cleared forms l_2 [2]_q = -1 and l_3 [2]_q^2 [3]_q = 2[3]_q - [2]_q of the displayed coefficients) and log_coeff_three_sub_naive (the comparison with the naive series). The conjecture form, its notes and the former vacuous Lean are in the Recycle Bin at fsh-guts/retired-blocks/quantum-observable-universes/2026-12-15-qlog-qheat-conjecture-form/." },
  ],
});
