import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-strand-doubling",
  title: "Proof of Cyclotomic doubling identity: $\\Phi_8(X) = \\Phi_4(X^2)$",
  uses: ["prop:cyclotomic-strand-doubling"],
});
