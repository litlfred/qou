import { proof } from "../../schema/builders";

export default proof({
  label: "prf:odd-even-difference-misses-parity-term",
  of: "prop:odd-even-difference-misses-parity-term",
  title: "Proof: The odd–even difference of the three-point gap does not contain the parity term",
  uses: ["prop:odd-even-difference-misses-parity-term"],
  lean: { ref: "qou:QOU.Nuclear.OddEvenSignatureCurvature.sig_decomposition" },
});
