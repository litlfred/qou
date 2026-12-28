import { remark } from "../../schema/builders";

export default remark({
  label: "rem:particle-chart-forms",
  title: "The charts of the other particles",
  interprets: "def:operator-chart",
  lean: { ref: "qou:QOU.StandardModel.OperatorChart.wordChart_operator" },
  uses: ["def:operator-chart", "def:photon-chart"],
  tags: ["particle", "braid-group", "chart"],
});
