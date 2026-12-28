import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lp-strong-duality",
  title: "Proof: strong duality for a standard-form real linear program",
  uses: ["prop:lp-strong-duality", "prop:lp-weak-duality-ordered-ring"],
});
