import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-augmentation-jet",
  title: "The augmentation jet of $H_n(q)$ vanishes, and a photon is not augmentation-normalised",
  lean: { ref: "qou:QOU.PhotonJet.photon_augmentation_jet" },
  uses: ["def:photon"],
  cites: ["iwahori1964", "kassel2008"],
  tags: ["photon", "hecke-algebra", "augmentation", "jet", "tangent-space"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-25",
      body: "Promoted on owner ruling 2026-11-25 (\"1y\"). Lean: `QOU.PhotonJet.photon_augmentation_jet`, assembling `hecke_sub_mul_self`, `augIdeal_mul_self` ($I \\cdot I = I$, added 2026-12-11), `augIdeal_mul_self_sign` and `augmentation_photon` (sorry-free, lean-direct exit 0). Measured independently over $\\mathbb{Q}(q)$: rank $I$ = rank $I^2$ = 5 in $H_3$ (`computations/probes/photon_jet_spectral/photon_jet_probe.py`).",
    },
  ],
});
