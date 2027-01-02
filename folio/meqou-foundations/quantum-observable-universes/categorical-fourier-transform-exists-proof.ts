import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-fourier-exists",
  of: "prop:categorical-fourier-exists",
  title: "Proof that the Fourier transform exists",
  uses: ["prop:categorical-fourier-exists", "prop:categorical-laplace-dual"],
});
