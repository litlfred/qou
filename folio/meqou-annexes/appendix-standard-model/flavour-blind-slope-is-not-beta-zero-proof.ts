import { proof } from "../../schema/builders";

export default proof({
  label: "prf:flavour-blind-slope-is-not-beta-zero",
  of: "prop:flavour-blind-slope-is-not-beta-zero",
  title: "Proof: A slope that does not see the number of flavours is not the one-loop beta coefficient",
  uses: ["prop:flavour-blind-slope-is-not-beta-zero"],
  lean: { ref: "qou:QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents.jmSu3_discrete_step_factorised" },
});
