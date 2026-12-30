import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-six-j-q-racah",
  title: "Proof that the quantum $6j$ symbols are $q$-Racah polynomials",
  uses: ["prop:quantum-six-j-q-racah", "prop:quantum-six-j-identities"],
});
