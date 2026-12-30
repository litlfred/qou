import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pair-activation",
  of: "prop:pair-activation",
  title: "Proof: one loop round an inactive pair activates it",
  uses: ["prop:pair-activation"],
  lean: { ref: "qou:QOU.PairActivation.pair_activation_all" },
});
