import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-wk-handedness",
  title: "Handedness",
  cites: ["klute2020-mit-8701", "lee-yang-1956", "wu1957parity", "sudarshan-marshak1958", "feynman-gellmann1958", "pdg2024"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-6 integration of PR #21946 (QOU.StandardModel.TauExclusiveDecaysAndCvcIsospinHvpBridge; " +
        "witness tau-exclusive-decays-and-cvc-isospin-hvp.witness.json): universal LFU cancellation " +
        "(g_tau/g_mu)_pi = 0.99645 and (g_tau/g_mu)_K = 0.98593, BR(tau -> K nu) = 0.6870-0.6921% " +
        "(-0.39 to -0.90 sigma), Koszul m_rho = 775.311 MeV yielding BR(tau -> pi pi0 nu) = 25.532% " +
        "(+0.47 sigma PDG), 7-stage telescoping CVC IB budget (-12.77e-10, +0.97 sigma), and " +
        "a_mu^(HVP,LO) = (711.4-715.7)e-10 (-0.30/+0.40 sigma WP25); F47 dynamical g_(rho gamma) " +
        "remains explicitly open.",
    },
  ],
});
