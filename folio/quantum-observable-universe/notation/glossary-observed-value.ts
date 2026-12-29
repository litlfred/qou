import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-observed-value",
  lean: { ref: "qou:QOU.BringsSurface.observedValue", validation: "not_checked" },
  title: "Observed pair ratio",
  tags: ["glossary", "brings-surface", "color-tube"],
  uses: ["def:color-tube-fibers", "rem:brings-smoothness"],
  defines: ["observed-value"],});
