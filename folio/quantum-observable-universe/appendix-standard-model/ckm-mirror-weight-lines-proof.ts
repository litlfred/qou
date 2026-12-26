import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ckm-mirror-weight-lines",
  of: "prop:ckm-mirror-weight-lines",
  title: "Proof of off the classical point, the mirror maps of the vacuum algebra are exactly the maps that swap its two weight lines",
  lean: { ref: "qou:QOU.StandardModel.CkmMirrorWeightLines.mirror_swaps_weight_lines" },
  uses: ["prop:ckm-mirror-weight-lines"],
});
