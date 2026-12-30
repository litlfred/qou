import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gauge-coupling-uniqueness",
  title: "Proof of Uniqueness of the scalar gauge coupling on $A \\otimes A$",
  uses: ["cor:gauge-coupling-uniqueness"],
});
