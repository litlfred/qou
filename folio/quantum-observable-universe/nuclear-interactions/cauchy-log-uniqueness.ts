import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cauchy-log-uniqueness",
  title: "A continuous function turning products into sums is a multiple of the logarithm",
  lean: {
    ref: "qou:QOU.Interactions.CauchyLog.continuous_mul_to_add_eq_log",
    validation: "not_checked",
  },
  uses: [],
  proofs: ["prf:cauchy-log-uniqueness"],
  tags: ["classical", "cauchy-functional-equation", "binding-functional", "extensivity"],
});
