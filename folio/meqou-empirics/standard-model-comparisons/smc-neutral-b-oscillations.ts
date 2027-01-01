import { prose } from "../../schema/builders";

/** Moved from the Volume II guides, numbers unchanged (owner tap 2027-01-01 21:40:14Z, "Yes, both steps"). */
export default prose({
  label: "prose:smc-neutral-b-oscillations",
  title: "Oscillations of neutral B mesons",
  cites: [],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-10 integration of PR #22002 (QOU.StandardModel.BMesonOscillationsSin2BetaAndPhiSBridge; " +
        "witness b-meson-oscillations-sin2beta-and-phis.witness.json): zero-fit Delta m_(B_d) " +
        "(-0.51 sigma), Delta m_(B_s) (-0.86 sigma, chi_s saturation), golden ratio (-0.44 sigma), " +
        "sin(2 beta) = 0.7193 (-0.01 sigma Belle II), and phi_s = -0.0376 rad (+0.60 sigma LHCb).",
    },
  ],
});
