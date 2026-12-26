import { proof } from "../../schema/builders";

export default proof({
  label: "prf:conditioned-expectation-scale-free",
  title: "Proof: the scale factor cancels from a conditioned expectation",
  uses: ["lem:conditioned-expectation-scale-free"],
});
