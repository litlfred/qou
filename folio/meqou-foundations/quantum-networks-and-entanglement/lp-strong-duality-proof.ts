import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lp-strong-duality",
  renamedFrom: ["meqou-annexes:prf:lp-strong-duality"],
  title: "Proof: strong duality for a standard-form real linear program",
  lean: { ref: "qou:QOU.Optimization.lp_strong_duality_items" },
  uses: ["prop:lp-strong-duality", "prop:lp-weak-duality-ordered-ring"],
});
