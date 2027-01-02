import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-steps",
  title: "Single steps form a quadric, and every passage is a sum of two steps",
  lean: { ref: "qou:QOU.StandardModel.OperatorChart.photon_steps", validation: "leanok" },
  uses: ["def:photon-chart", "prop:photon-chart-coordinates"],
  tags: ["photon", "pilot-wave", "quadric"],
  proofs: ["prf:photon-steps"],
});
