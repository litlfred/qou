import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cauchy-log-uniqueness",
  title: "Proof that a continuous function turning products into sums is a multiple of the logarithm",
  uses: ["prop:cauchy-log-uniqueness"],
});
