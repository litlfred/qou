import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descended-level-zero",
  of: "prop:descended-level-zero",
  title: "Proof that the transients are traceless in the Habiro evaluation",
  uses: ["prop:descended-level-zero", "prop:descended-counted-once", "rem:descended-level-zero-commutative-model"],
  cites: ["habiro2008"],
  lean: { ref: "qou:QOU.Descent.HabiroTransient.even_regular_sum_eq_zero" },
});
