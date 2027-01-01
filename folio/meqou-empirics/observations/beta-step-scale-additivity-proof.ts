import { proof } from "../../schema/builders";

export default proof({
  label: "prf:beta-step-scale-additivity",
  of: "prop:beta-step-scale-additivity",
  title: "Proof that an additive braid energy has one step per crossing",
  uses: ["prop:beta-step-scale-additivity"],
});
