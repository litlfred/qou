import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shifted-ladder-leading-bias-cancellation",
  title: "Exact quadratic cancellation identity for leading-bias subtraction on shifted sequences",
  lean: {
    ref: "qou:QOU.QBeta.CkLeadingBiasCorrection.bias_correction_recovers_alg",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:shifted-ladder-leading-bias-cancellation"],
  cites: ["jones1987"],
  tags: ["ring-identity", "ladder-sequence", "bias-correction"],
});
