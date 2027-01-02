import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-ns-nonlinear-uniqueness",
  title: "Proof of the enstrophy bound and of uniqueness",
  uses: ["prop:q-ns-nonlinear-uniqueness", "def:q-fourier-model", "prop:q-fourier-model-spectral-sobolev"],
});
