import { proof } from "../../schema/builders";

export default proof({
  label: "prf:threshold-matching-does-not-fix-seesaw-exponent",
  of: "prop:threshold-matching-does-not-fix-seesaw-exponent",
  title: "Proof of the two-stage threshold matching fixes the infrared interval only from given coupling differences, and alone allows every value",
  lean: { ref: "qou:QOU.StandardModel.MajoranaScaleThresholdMatching.threshold_tIR_unique" },
  uses: ["prop:threshold-matching-does-not-fix-seesaw-exponent"],
});
