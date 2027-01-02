import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twist-symmetric-power",
  of: "prop:twist-symmetric-power",
  title: "Proof of the twist of a symmetric power",
  uses: ["prop:twist-symmetric-power"],
  lean: { ref: "qou:QOU.PreTranscription.T2TwistTensorPower.twist_symmetric_power" },
});
