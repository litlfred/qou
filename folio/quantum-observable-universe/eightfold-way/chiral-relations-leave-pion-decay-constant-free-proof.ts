import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chiral-relations-leave-pion-decay-constant-free",
  of: "prop:chiral-relations-leave-pion-decay-constant-free",
  title: "Proof that the chiral relations leave the pion decay constant free",
  uses: ["prop:chiral-relations-leave-pion-decay-constant-free"],
  lean: { ref: "qou:QOU.StandardModel.PionDecayConstantUndetermined.pion_decay_constant_every_item" },
});
