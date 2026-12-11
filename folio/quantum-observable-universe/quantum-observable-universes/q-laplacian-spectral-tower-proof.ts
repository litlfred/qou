import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-laplacian-spectral-tower",
  title: "Proof of the q-Laplacian spectral tower and its root-of-unity truncation",
  uses: [
    "prop:q-laplacian-spectral-tower",
    "def:q-harmonic-form",
    "prop:kelvin-dispersion-derivation",
  ],
});
