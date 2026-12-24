import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-two-unit-circle-root-structure",
  title: "Roots of the real cubic of the deformed $5_2$ curve on the unit circle",
  tags: ["five-two", "cubic", "root-structure", "intermediate-value", "deformed-saddle"],
  lean: {
    ref: "qou:QOU.QBeta.FiveTwoDeformedSaddle.exists_pinning_data",
    validation: "leanok",
  },
  uses: ["prop:five-two-volume-constant"],
  cites: ["ohtsuki2016"],
});
