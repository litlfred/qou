import { proof } from "../../schema/builders";

export default proof({
  label: "prf:active-pair-crossings",
  of: "prop:active-pair-crossings",
  title: "Proof: activating a pair needs at least eight crossings",
  uses: ["prop:active-pair-crossings", "prop:pair-activation"],
  lean: { ref: "qou:QOU.ActivationCost.activation_cost" },
});
