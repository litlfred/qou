import { prose } from "../../schema/builders";

/** Moved from the Volume II guides, numbers unchanged (owner tap 2027-01-01 21:40:14Z, "Yes, both steps"). */
export default prose({
  label: "prose:smc-strong-cp-and-exotic-hadrons",
  title: "The strong CP angle, glueballs and exotic hadrons",
  cites: [],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21866 (QOU.StandardModel.StrongCPRealQOrientationAndEDMBoundsBridge; witness computations/standard_model/strong-cp-real-q-orientation-and-edm-bounds.witness.json: real-q Strong-CP orientation lock without an axion, |phi_q| < 9.30e-12 rad) and PR #21890 (QOU.MassTheory.GlueballsDarkYMAndExoticHadronsKoszulBridge; witness computations/standard_model/glueballs-dark-ym-and-exotic-hadrons-koszul.witness.json: pure-YM QCD & SU(7)_dark glueballs, f_0(1370/1500/1710) mixing, and exotic X(3872)/T_cc+/T_bb-/P_c thresholds).",
    },
  ],
});
