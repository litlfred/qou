import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-fourier-exists",
  title: "Proof of existence of the categorical Fourier transform",
  uses: ["prop:categorical-fourier-exists", "def:categorical-fourier", "prop:categorical-laplace-exists", "prop:categorical-coordinate-ring", "conj:categorical-laplace-monoidal"],
});
