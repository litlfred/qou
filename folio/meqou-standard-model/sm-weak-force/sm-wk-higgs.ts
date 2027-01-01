import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-wk-higgs",
  title: "Mass",
  cites: ["klute2020-mit-8701", "tong-sm-lectures", "englert-brout1964", "higgs1964", "guralnik-hagen-kibble1964", "anderson1963", "pdg2024"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21900 (QOU.StandardModel.MWTopHelicityAndRTauBridge; witness computations/standard_model/mw-top-helicity-and-rtau.witness.json): custodial M_W (-0.04 sigma ATLAS 2024, +0.51 sigma CMS 2024, +7.26 sigma CDF-II T_eff), top helicity fractions (F_0 = 0.6864 -0.47 sigma, F_L = 0.3121 -0.27 sigma), hadronic R_tau (-0.126 sigma), and 4-loop alpha_s(M_Z) = 0.11787 (-0.15 sigma).",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-19 Track-2 Pillar 12 integration (PR #22128, GenericQOUSupertraceDiophantineAndVeltmanExhaustionBridge; 135/130-dps dual-engine 2-loop RG witness, 4.21e-128 parity, fake_retirements = 0): exact Diophantine uniqueness of SU(7)_dark n_f = 1 (124 = 124 swap duality) for Str(1) = 0 without graviton, global mod-4 graviton obstruction leaving Str(1) = +2, and 2-loop SM RG Veltman running remaining negative past M_Pl (zero crossing at 8.95e22 GeV), keeping all-orders a_0 Lambda_cc and a_2 Higgs hierarchy explicitly open.",
    },
  ],
});
