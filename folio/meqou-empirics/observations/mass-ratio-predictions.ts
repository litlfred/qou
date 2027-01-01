import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:def:vacuum-volume-scale",
  label: "rem:mass-ratio-predictions",
  title: "Theoretical mass ratios from the mass identity",
  uses: ["meqou-standard-model:def:vacuum-volume-scale"],
  tags: ["mass", "prediction", "observation"],
});
