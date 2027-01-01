import { prose } from "../../schema/builders";

/** Moved from the Volume II guides, numbers unchanged (owner tap 2027-01-01 21:40:14Z, "Yes, both steps"). */
export default prose({
  label: "prose:smc-two-photon-decays-and-muon",
  title: "Two-photon decays and the magnetic moment of the muon",
  cites: [],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21904 (QOU.StandardModel.ChiralAnomalyTwoPhotonAndHlblG2Bridge; witness computations/standard_model/chiral-anomaly-two-photon-and-hlbl-g2.witness.json): ABJ N_c = 3 uniqueness (-1.42 sigma LO / +1.51 sigma NLO vs PrimEx-II), mixing-angle-free FKS sum rule, Koszul double-VMD HLbL (83.683e-11, -0.46 sigma WP20) completing zero-fit muon g-2 (-0.94 sigma FNAL 2023; F47 dynamical g_(rho,gamma) explicitly open).",
    },
  ],
});
