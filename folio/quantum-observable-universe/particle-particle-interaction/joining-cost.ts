import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:joining-cost",
  title: "Joining two particles costs at least four crossings",
  lean: { ref: "qou:QOU.JoiningCost.joining_cost" },
  uses: ["def:joined-pair"],
  proofs: ["prf:joining-cost"],
  tags: ["crossing-number", "joining"],
});
