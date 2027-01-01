import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-beta-c-k-leading-bias-correction-identity",
  title:
    "Leading-bias correction identity for joint-fit extraction of the $c_k$ ladder — $\\hat c_k - \\hat c_{k+1} \\cdot u_0 = c_k^{\\mathrm{alg}} - c_{k+2}^{\\mathrm{alg}} \\cdot u_0^2$ under $\\hat c_j = c_j^{\\mathrm{alg}} + c_{j+1}^{\\mathrm{alg}} \\cdot u_0$",
  lean: {
    ref: "qou:QOU.QBeta.CkLeadingBiasCorrection.bias_correction_recovers_alg",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:prop:shifted-ladder-leading-bias-cancellation", "prop:q-beta-c-2-eq-neg-one-structural"
  ],
  cites: ["jones1987"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/qbeta/qbeta_ck_truncation_bias_correction_probe.py",
    witness:
      "computations/qbeta/qbeta-ck-truncation-bias-correction-probe.witness.json",
    status: "verified",
  },
  tags: [
    "q-beta",
    "precision-ladder",
    "structural",
    "c-k",
    "generating-function",
    "bias-correction",
    "categorical-derivation",
  ],
});
