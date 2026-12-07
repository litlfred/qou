import { proof } from "../../schema/builders";

export default proof({
  label: "prf:optimal-normal-form-valley",
  title: "Proof that a prefix-closed normal-form support collapses to exactly $A$ terms",
  uses: ["thm:optimal-normal-form-valley", "def:gs-quotient-ideals-I8-I9"],
});
