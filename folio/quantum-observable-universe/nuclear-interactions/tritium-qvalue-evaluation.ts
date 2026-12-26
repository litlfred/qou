import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tritium-qvalue-evaluation",
  interprets: "prop:tritium-qvalue-symbolic",
  title: "Tritium Q-value at the aether deformation parameter",
  uses: ["prop:tritium-qvalue-symbolic", "def:aether-parameter"],
  cites: ["codata2022"],
  tags: ["tritium", "q-value", "comparison-with-experiment"],
});
