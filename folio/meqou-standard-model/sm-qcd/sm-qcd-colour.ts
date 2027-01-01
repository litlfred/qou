import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-qcd-colour",
  title: "Colour",
  cites: ["klute2020-mit-8701", "tong-sm-lectures"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21934 (QOU.MassTheory.QCDDeconfinementChiralCondensateAndDarkPTBridge; witness computations/standard_model/qcd-tc-chiral-condensate-and-dark-pt.witness.json): GMOR chiral condensate 271.965 MeV (-0.007 sigma vs FLAG 2024; 273.670 MeV +0.33 sigma Reeb arm), Koszul-HRG QCD crossover T_c = 160.23 MeV (+1.41% vs Wuppertal-Budapest), and SU(7)_dark strongly first-order confinement PT (46.9 nHz NANOGrav / 0.22-2.82 mHz LISA).",
    },
  ],
});
