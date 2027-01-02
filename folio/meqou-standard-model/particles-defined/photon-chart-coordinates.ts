import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-chart-coordinates",
  title: "The colour weights are coordinates on the space of passages",
  lean: { ref: "qou:QOU.StandardModel.OperatorChart.photon_chart", validation: "leanok" },
  uses: ["def:photon-chart"],
  tags: ["photon", "chart", "colour-weights"],
  proofs: ["prf:photon-chart-coordinates"],
});
