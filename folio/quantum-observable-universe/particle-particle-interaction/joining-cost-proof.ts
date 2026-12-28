import { proof } from "../../schema/builders";

export default proof({
  label: "prf:joining-cost",
  of: "prop:joining-cost",
  title: "Joining two particles costs at least four crossings",
  uses: ["prop:joining-cost", "def:joined-pair"],
  lean: { ref: "qou:QOU.JoiningCost.joining_cost" },
});
