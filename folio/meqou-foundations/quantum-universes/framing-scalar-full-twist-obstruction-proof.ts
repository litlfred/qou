import { proof } from "../../schema/builders";

export default proof({
  label: "prf:framing-scalar-full-twist-obstruction",
  renamedFrom: ["prf:scalar-does-not-remove-full-twist"],
  title: "Proof: a framing scalar cannot remove the two-strand full twist unless $q^4 = 1$",
  uses: ["prop:framing-scalar-full-twist-obstruction"],
});
