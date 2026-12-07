import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-fourier-unique",
  title: "Proof of uniqueness of the categorical Fourier transform",
  uses: ["prop:categorical-fourier-unique", "prop:categorical-laplace-unique", "conj:categorical-laplace-monoidal"],
});
