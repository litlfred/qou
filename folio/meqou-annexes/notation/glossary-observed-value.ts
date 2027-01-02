import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-observed-value",
  lean: { ref: "qou:QOU.BringsSurface.observedValue", validation: "not_checked" },
  title: "Observed pair ratio",
  tags: ["glossary", "brings-surface", "color-tube"],
  uses: ["meqou-geometry-and-mass:def:color-tube-fibers", "meqou-geometry-and-mass:rem:brings-smoothness"],
  defines: ["observed-value"],});
