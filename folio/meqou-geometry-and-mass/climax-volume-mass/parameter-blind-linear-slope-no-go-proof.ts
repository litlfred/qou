import { proof } from "../../schema/builders";

export default proof({
  label: "prf:parameter-blind-linear-slope-no-go",
  title: "Proof of the parameter-blind linear-slope obstruction and discrete step identities",
  of: "prop:parameter-blind-linear-slope-no-go",
  uses: ["prop:parameter-blind-linear-slope-no-go"],
  lean: { ref: "qou:QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents.jmSu3_discrete_step_factorised" },
});
