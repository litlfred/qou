import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-fourier-unique",
  of: "prop:categorical-fourier-unique",
  title: "Proof of uniqueness of the Fourier transform",
  uses: ["prop:categorical-fourier-unique", "prop:categorical-fourier-exists", "prop:categorical-laplace-unique"],
});
