import { prose } from "../../schema/builders";

/** Moved from the Volume II guides, numbers unchanged (owner tap 2027-01-01 21:40:14Z, "Yes, both steps"). */
export default prose({
  label: "prose:smc-nucleon-compton",
  title: "Compton scattering on a nucleon",
  cites: ["pdg2024"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21941 (QOU.StandardModel.NucleonPolarizabilitiesAndBaldinSumRuleBridge; witness computations/standard_model/nucleon-polarizabilities-and-baldin-sum-rule.witness.json): exact 10:1 BKM chiral pion-cloud ratio, zero-fit Baldin sum rule 13.794 (-0.015 sigma vs PDG/MAMI 13.8 +/- 0.4), 3:2 Langevin diamagnetic split (+0.47 sigma), and Delta(1232) paramagnetic cancellation & gamma_0^p sign flip.",
    },
  ],
});
