import { proof } from "../../schema/builders";

export default proof({
  label: "prf:uq-gl5-conjugate-channel-couplings",
  of: "prop:uq-gl5-conjugate-channel-couplings",
  title: "Proof of georgi Jarlskog double ratios of the four minuscule quantum gl five channels: g in the vertex and rigid dual channels and its bar image in the leg reversed and fixed leg dual channels, for every q",
  lean: { ref: "qou:QOU.StandardModel.UqGl5KleinGroupAndPremiseBAuditBridge.real_q_rigid_dual_breaks_premise_b_strictly" },
  uses: ["prop:uq-gl5-conjugate-channel-couplings"],
});
