import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hadron-half-life-comparison",
  interprets: "prop:hadron-half-life",
  title: "Comparison of the half-life sensitivity at the aether parameter",
  uses: ["prop:hadron-half-life"],
});
