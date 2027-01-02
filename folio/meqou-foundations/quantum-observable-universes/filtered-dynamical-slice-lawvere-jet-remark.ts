import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:filtered-dynamical-slice",
  label: "rem:filtered-dynamical-slice-lawvere-jet",
  title: "First-order $N = 1$ dual-number specialization and Lawvere tangent jets",
  cites: ["lawvere1979"],
  tags: ["counting-ring", "dual-numbers", "categorical-dynamics", "lawvere"],
  uses: ["def:filtered-dynamical-slice", "thm:ontological-transcription-counting-ring"],
});
