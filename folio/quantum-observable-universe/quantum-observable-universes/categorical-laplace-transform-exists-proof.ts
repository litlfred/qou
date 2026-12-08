import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-laplace-exists",
  title: "Proof of existence of the categorical Laplace transform",
  uses: ["prop:categorical-laplace-exists", "prop:q-exponential-exists", "conj:categorical-laplace-monoidal"],
});
