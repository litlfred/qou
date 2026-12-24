import { remark } from "../../schema/builders";

export default remark({
  label: "rem:unified-iterative-correction-comparison",
  interprets: "rem:unified-iterative-correction",
  title: "Comparison of the unified iterative correction with measurement",
  uses: ["rem:unified-iterative-correction"],
});
