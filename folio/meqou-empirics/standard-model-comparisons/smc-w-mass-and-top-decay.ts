import { prose } from "../../schema/builders";

/** Moved from the Volume II guides, numbers unchanged (owner tap 2027-01-01 21:40:14Z, "Yes, both steps"). */
export default prose({
  label: "prose:smc-w-mass-and-top-decay",
  title: "The W mass, top decay and the strong coupling",
  cites: ["pdg2024"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21900 (QOU.StandardModel.MWTopHelicityAndRTauBridge; witness computations/standard_model/mw-top-helicity-and-rtau.witness.json): custodial M_W (-0.04 sigma ATLAS 2024, +0.51 sigma CMS 2024, +7.26 sigma CDF-II T_eff), top helicity fractions (F_0 = 0.6864 -0.47 sigma, F_L = 0.3121 -0.27 sigma), hadronic R_tau (-0.126 sigma), and 4-loop alpha_s(M_Z) = 0.11787 (-0.15 sigma).",
    },
  ],
});
