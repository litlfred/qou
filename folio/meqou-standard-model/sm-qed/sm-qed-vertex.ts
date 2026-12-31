import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-qed-vertex",
  title: "One vertex",
  cites: ["klute2020-mit-8701"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21904 (QOU.StandardModel.ChiralAnomalyTwoPhotonAndHlblG2Bridge; witness computations/standard_model/chiral-anomaly-two-photon-and-hlbl-g2.witness.json): ABJ N_c = 3 uniqueness (-1.42 sigma LO / +1.51 sigma NLO vs PrimEx-II), mixing-angle-free FKS sum rule, Koszul double-VMD HLbL (83.683e-11, -0.46 sigma WP20) completing zero-fit muon g-2 (-0.94 sigma FNAL 2023; F47 dynamical g_(rho,gamma) explicitly open).",
    },
  ],
});
