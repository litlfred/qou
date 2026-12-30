import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hadron-half-life-comparison",
  interprets: "meqou-standard-model:def:hadron-half-life",
  title: "Comparison of the half-life sensitivity at the aether deformation parameter",
  uses: ["meqou-standard-model:def:hadron-half-life"],
});
