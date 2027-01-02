import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:natural-operators",
  title: "Words and passages are natural, and braided functors carry passages along",
  lean: { ref: "qou:QOU.StandardModel.OperatorChart.natural_operators", validation: "leanok" },
  uses: ["def:copies-operator", "def:photon"],
  tags: ["photon", "naturality", "braided-category"],
  cites: ["joyal1993"],
  proofs: ["prf:natural-operators"],
});
