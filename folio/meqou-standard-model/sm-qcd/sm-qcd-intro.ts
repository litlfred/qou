import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-qcd-intro",
  title: "Reading guide",
  cites: [],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-9 integration of PR #21981 (QOU.MassTheory.AdlerRatioThresholdStaircaseAndDrellYanColorBridge; " +
        "witness adler-ratio-threshold-staircase-and-drell-yan.witness.json): 4-loop Adler R(s) " +
        "plateaus (2 -> 10/3 -> 11/3 -> 5) matching BESIII (-0.85 sigma), CLEO (-0.56 sigma), " +
        "PETRA (-0.94 sigma), and LEP R_l^0 (-1.11 sigma), with opposite-power 1/N_c Drell-Yan " +
        "forming an N_c^2 = 9 discriminator ruling out N_c = 1, 2, 4 at > 20 sigma.",
    },
  ],
});
