import { prose } from "../../schema/builders";

export default prose({
  label: "prose:conditional-hypotheses-isospin-deuteron-radiative-intro",
  uses: ["conj:muon-lepton-relation"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-10 integration of PR #21991 (QOU.Nuclear.SolarLuminosityCNOAndSNONeutralCurrentBridge; " +
        "witness solar-luminosity-cno-and-sno-nc.witness.json): solar pp-CNO luminosity sum rule, " +
        "SNO neutral-current flux triangle (+0.71 sigma), and Gamow-peak q_0-thermostat lock.",
    },
  ],
});
