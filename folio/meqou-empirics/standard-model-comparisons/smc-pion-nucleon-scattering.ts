import { prose } from "../../schema/builders";

/** Moved from the Volume II guides, numbers unchanged (owner tap 2027-01-01 21:40:14Z, "Yes, both steps"). */
export default prose({
  label: "prose:smc-pion-nucleon-scattering",
  title: "Pion--nucleon scattering",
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
