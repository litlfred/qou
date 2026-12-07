import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-laplace-unique",
  title: "Proof of uniqueness of the categorical Laplace transform",
  uses: ["prop:categorical-laplace-unique", "conj:categorical-laplace-monoidal", "prop:q-exponential-unique"],
});
