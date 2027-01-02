import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:double-slit-massive-pattern",
  label: "rem:double-slit-two-modes",
  title: "Two scattering modes and band-width anomalies",
  uses: [
    "rem:double-slit-massive-pattern",
    "meqou-foundations:def:probe-increment",
    "meqou-standard-model:rem:knot-basis-color-content",
  ],
  tags: ["double-slit", "scattering", "band-width", "observation", "anomaly", "color-content"],
  simulator: { ref: "sim:double-slit-analytical" },
});
