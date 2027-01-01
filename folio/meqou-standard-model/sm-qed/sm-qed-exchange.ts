import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-qed-exchange",
  title: "The photon",
  cites: ["klute2020-mit-8701", "tong-sm-lectures", "pdg2024"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21941 (QOU.StandardModel.NucleonPolarizabilitiesAndBaldinSumRuleBridge; witness computations/standard_model/nucleon-polarizabilities-and-baldin-sum-rule.witness.json): exact 10:1 BKM chiral pion-cloud ratio, zero-fit Baldin sum rule 13.794 (-0.015 sigma vs PDG/MAMI 13.8 +/- 0.4), 3:2 Langevin diamagnetic split (+0.47 sigma), and Delta(1232) paramagnetic cancellation & gamma_0^p sign flip.",
    },
  ],
});
