import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lp-weak-duality-ordered-ring",
  renamedFrom: ["meqou-annexes:prf:lp-weak-duality-ordered-ring"],
  title: "Proof: weak duality over an ordered commutative ring",
  lean: { ref: "qou:QOU.Optimization.lp_weak_duality_every_item" },
  uses: ["prop:lp-weak-duality-ordered-ring"],
});
