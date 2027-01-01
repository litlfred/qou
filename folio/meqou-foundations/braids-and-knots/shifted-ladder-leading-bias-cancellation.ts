import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shifted-ladder-leading-bias-cancellation",
  renamedFrom: ["prop:q-beta-c-k-leading-bias-correction-identity"],
  title: "Exact quadratic cancellation identity for leading-bias subtraction on shifted sequences",
  lean: {
    ref: "qou:QOU.QBeta.CkLeadingBiasCorrection.bias_correction_recovers_alg",
    validation: "leanok",
  },
  computation: {
    engine: "python+mpmath",
    script: "computations/qbeta/qbeta_ck_truncation_bias_correction_probe.py",
    witness: "computations/qbeta/qbeta-ck-truncation-bias-correction-probe.witness.json",
    status: "verified",
  },
  uses: [],
  proofs: ["prf:shifted-ladder-leading-bias-cancellation"],
  cites: ["jones1987"],
  tags: ["ring-identity", "ladder-sequence", "bias-correction"],
});
