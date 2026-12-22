import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-fourier-model-spectral-sobolev",
  title: "Proof of the discrete spectrum and Sobolev embedding in the $q$-Fourier model",
  uses: ["prop:q-fourier-model-spectral-sobolev", "def:q-fourier-model"],
});
