import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-trace-reading-powers-of-two",
  of: "prop:meson-trace-reading-powers-of-two",
  title: "Proof of the power-of-two exclusion",
  uses: ["prop:meson-trace-reading-powers-of-two"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonJonesTraceUnitRatio.two_zpow_ne_twelve" },
});
