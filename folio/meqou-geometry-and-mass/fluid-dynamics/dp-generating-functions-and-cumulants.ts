import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:dp-generating-functions-and-cumulants",
  renamedFrom: ["thm:divided-power-generating-functions"],
  title: "Divided-power generating functions: binomial products, cumulants, involutions, and Todd series",
  lean: { ref: "qou:DividedPowers.divided_power_generating_functions", validation: "leanok" },
  proofs: ["prf:dp-generating-functions-and-cumulants"],
  uses: ["thm:dp-exponential-and-logarithm"],
  cites: ["berthelot1974"],
  tags: ["commutative-ring", "divided-powers", "generating-functions", "cumulants"],
});
