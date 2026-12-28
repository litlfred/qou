import { definition } from "../../schema/builders";

export default definition({
  label: "def:copies-operator",
  title: "Operator on copies of a particle",
  tags: ["braided-category", "naturality", "braid-group", "definition"],
  defines: ["copies-operator"],
  cites: ["joyal1993"],
  lean: { ref: "qou:QOU.StandardModel.OperatorChart.CopiesOperator", validation: "leanok" },
});
