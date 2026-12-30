import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-logarithm-exists",
  renamedFrom: ["rem:q-logarithm-exists-argument"],
  title: "Proof that the $q$-logarithm is the inverse series of $\\exp_q$",
  uses: ["prop:q-logarithm-exists"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "The argument is the human version of the Lean in q-logarithm-exists.lean (issue #14544): the approximants are approx, the first-order step is subst_add_sub_dvd, locality is subst_sub_dvd, existence is subst_inverse, uniqueness eq_of_subst_eq_X, the other composite subst_eq_X_of_subst_eq_X (through Mathlib's subst_comp_subst_apply), and the coefficients log_coeff_two_three and log_coeff_three_sub_naive. The previous remark text is in the Recycle Bin at fsh-guts/retired-blocks/quantum-observable-universes/2026-12-15-qlog-qheat-conjecture-form/." },
  ],
});
