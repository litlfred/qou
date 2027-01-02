import { remark } from "../../schema/builders";

export default remark({
  label: "rem:unified-iterative-correction-comparison",
  interprets: "meqou-standard-model:rem:unified-iterative-correction",
  title: "Comparison of the unified iterative correction with measurement",
  uses: ["meqou-standard-model:rem:unified-iterative-correction"],
});
