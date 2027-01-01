import { prose } from "../../schema/builders";

/** Moved from the Volume II guides, numbers unchanged (owner tap 2027-01-01 21:40:14Z, "Yes, both steps"). */
export default prose({
  label: "prose:smc-condensate-and-crossover",
  title: "The chiral condensate and the deconfinement temperature",
  cites: [],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21934 (QOU.MassTheory.QCDDeconfinementChiralCondensateAndDarkPTBridge; witness computations/standard_model/qcd-tc-chiral-condensate-and-dark-pt.witness.json): GMOR chiral condensate 271.965 MeV (-0.007 sigma vs FLAG 2024; 273.670 MeV +0.33 sigma Reeb arm), Koszul-HRG QCD crossover T_c = 160.23 MeV (+1.41% vs Wuppertal-Budapest), and SU(7)_dark strongly first-order confinement PT (46.9 nHz NANOGrav / 0.22-2.82 mHz LISA).",
    },
  ],
});
