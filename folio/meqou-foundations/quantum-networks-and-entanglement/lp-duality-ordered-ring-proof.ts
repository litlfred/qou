import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lp-duality-ordered-ring",
  renamedFrom: ["meqou-annexes:prf:lp-duality-ordered-ring"],
  of: "thm:lp-duality-ordered-ring",
  title: "Proof of linear programming duality over an ordered commutative ring",
  uses: ["thm:lp-duality-ordered-ring", "prop:ordered-ring-farkas"],
  lean: { ref: "qou:ToricConicOpt.OrderedRing.lp_duality_ordered_ring" },
});
