import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lp-duality-hypothesis-iff-bounded",
  title: "Proof: the finite LP-duality hypothesis holds exactly for feasible, bounded operator-selection LPs",
  uses: ["prop:lp-duality-hypothesis-iff-bounded", "meqou-foundations:prop:lp-weak-duality-ordered-ring", "meqou-foundations:prop:lp-strong-duality"],
});
