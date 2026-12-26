import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-form-scale-free",
  title: "Proof: the snake identities do not fix the scale of the Frobenius form",
  uses: ["lem:frobenius-form-scale-free"],
});
