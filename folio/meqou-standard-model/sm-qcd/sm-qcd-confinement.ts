import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-qcd-confinement",
  title: "Confinement",
  cites: ["klute2020-mit-8701", "tong-sm-lectures"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21866 (QOU.StandardModel.StrongCPRealQOrientationAndEDMBoundsBridge; witness computations/standard_model/strong-cp-real-q-orientation-and-edm-bounds.witness.json: real-q Strong-CP orientation lock without an axion, |phi_q| < 9.30e-12 rad) and PR #21890 (QOU.MassTheory.GlueballsDarkYMAndExoticHadronsKoszulBridge; witness computations/standard_model/glueballs-dark-ym-and-exotic-hadrons-koszul.witness.json: pure-YM QCD & SU(7)_dark glueballs, f_0(1370/1500/1710) mixing, and exotic X(3872)/T_cc+/T_bb-/P_c thresholds).",
    },
  ],
});
