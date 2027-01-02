import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ordered-ring-farkas",
  renamedFrom: ["meqou-annexes:prf:ordered-ring-farkas"],
  title: "Proof: Farkas' lemma and Motzkin's transposition over an ordered commutative ring",
  uses: ["prop:ordered-ring-farkas"],
  lean: { ref: "qou:ToricConicOpt.OrderedRing.farkas_motzkin_every_item" },
});
