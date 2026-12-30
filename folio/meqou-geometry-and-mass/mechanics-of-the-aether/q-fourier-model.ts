import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-fourier-model",
  defines: ["q-fourier-model"],
  title: "The $q$-Fourier model of the $q$-Laplacian on the circle",
  uses: ["meqou-foundations:rem:q-laplacian-interpretation", "prop:kelvin-dispersion-derivation"],
  tags: ["q-laplacian", "fourier", "sobolev", "spectral-theory"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Adopted as a definition by owner card tap 17:27:47Z 2026-12-15, option \"Model as definition, prove (a),(c)\" (thread \"Define and report the T3 braid conjectures\", issue #14939). Whether the 1-forms of the aether realise this model stays open (conj:q-spectral-sobolev); the cited quantum Peter-Weyl theorem, prop:quantum-peter-weyl, does not by itself settle it." },
  ],
});
