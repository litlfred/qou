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
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-20 General Tower Pillar T16 integration (PR #22144, GeneralTowerSUNConfinementKStringAndLargeNPlanarBridge; top-down exhaustion across N = 2..9, 130/120/85-dps dual-engine witness, 4.01e-120 parity, fake_retirements = 0): proves Casimir k-string law (N-1) sigma_k = k(N-k) sigma_1, strict subadditivity, SU(3) as largest single-tension rank vs SU(7)_dark supporting 3 stable dark k-strings (1 : 5/3 : 2), Casimir-below-sine bracket, and 't Hooft 1/N planar factors (2.333x, 5.444x, 29.64x), keeping 4D YM mass gap explicitly open.",
    },
  ],
});
