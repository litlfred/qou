import { remark } from "../../schema/builders";

export default remark({
  label: "rem:exterior-square-borromean-comparison",
  interprets: "prop:exterior-square-borromean",
  title: "Comparison of the strand-pair count with the measured fine-structure constant",
  uses: ["prop:exterior-square-borromean", "rem:alpha-em-categorical-trace"],
});
