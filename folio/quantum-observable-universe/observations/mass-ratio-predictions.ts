import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:volume-scale",
  label: "rem:mass-ratio-predictions",
  title: "Theoretical mass ratios from the mass identity",
  uses: ["def:volume-scale"],
  tags: ["mass", "prediction", "observation"],
});
