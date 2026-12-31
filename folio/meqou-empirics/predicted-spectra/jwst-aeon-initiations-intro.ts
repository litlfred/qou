import { prose } from "../../schema/builders";

export default prose({
  label: "prose:jwst-aeon-initiations-intro",
  title: "JWST observations and aeon initiations",
  cites: ["matthee2024", "greene2024"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-8 integration of PR #21966 (QOU.StandardModel.EtheringtonDistanceDualityTolmanAndSNIaBridge; " +
        "witness etherington-duality-tolman-and-snia.witness.json): Etherington eta_DD = 1 to " +
        "1.94e-121, axion-free transparency (#21866) clearing Pantheon+/DESI, Tolman 216x dimming " +
        "at JWST z = 5, and Delta M_B = +0.1758 mag SH0ES/Planck bridge.",
    },
  ],
});
