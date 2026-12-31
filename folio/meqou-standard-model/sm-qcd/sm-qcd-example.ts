import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-qcd-example",
  title: "Worked example",
  cites: [],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-6 integration of PR #21950 (QOU.StandardModel.PionNucleonScatteringGMOAndSigmaTermBridge; " +
        "witness pion-nucleon-scattering-gmo-and-sigma-term.witness.json): Weinberg-Tomozawa " +
        "collapse a+ = 0 (+0.64 sigma) and a- = a_WT > 0, GMO coupling g_(pi NN)^2/(4 pi) = 13.661 " +
        "(-0.194 sigma), Adler-Weisberger I_AW = 44.392 mb (-0.054 sigma, 28x collapse), and " +
        "exact Feynman-Hellmann monotonicity mapping the 3.98 sigma Roy-Steiner vs FLAG sigma_(pi N) " +
        "tension to a +9.74% shift on SU(7)_dark DM direct detection.",
    },
  ],
});
