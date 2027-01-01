import { proof } from "../../schema/builders";

export default proof({
  label: "prf:conditioned-expectation-scale-free",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.conditioned_expectation_scale_free" },
  title: "Proof: the scale factor cancels from a conditioned expectation",
  uses: ["lem:conditioned-expectation-scale-free"],
});
