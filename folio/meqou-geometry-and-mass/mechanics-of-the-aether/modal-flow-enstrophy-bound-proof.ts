import { proof } from "../../schema/builders";

export default proof({
  label: "prf:modal-flow-enstrophy-bound",
  title: "Proof of the enstrophy bound and of uniqueness",
  uses: ["prop:modal-flow-enstrophy-bound", "def:q-fourier-model", "prop:q-fourier-model-spectral-sobolev"],
});
