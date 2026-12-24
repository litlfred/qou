import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-laplacian-spectral-tower",
  title: "Proof of the q-Laplacian spectral tower and its root-of-unity truncation",
  uses: [
    "prop:q-laplacian-spectral-tower",
    "def:q-harmonic-form",
    "prop:kelvin-dispersion-derivation",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \", the one in which it is also computed in the [Kelvin dispersion derivation](#prop:kelvin-dispersion-derivation)\" (forward link to a later chapter.)" },
  ],
});
