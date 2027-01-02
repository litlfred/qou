import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nonabelian-koszul-and-generic-strand-pullback-comparison",
  title:
    "Odd-colour cover-rank analysis, non-Abelian Casimir--Koszul shifts, weak-before-colour asymptotic-freedom loss, and $\\mathrm{SU}(7)_{\\mathrm{dark}}$ asymmetric dark-baryon bracket at 85 dps",
  interprets:
    "meqou-standard-model:thm:nonabelian-koszul-and-generic-strand-pullback",
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/nonabelian_koszul_af_and_wdark_adm_probe.py",
    witness: [
      "computations/standard_model/generic-strand-pullback-bsm.witness.json",
      "computations/standard_model/nonabelian-koszul-af-and-wdark-adm.witness.json",
    ],
  },
  uses: [
    "meqou-standard-model:thm:nonabelian-koszul-and-generic-strand-pullback",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "codata2022",
    "pdg2024",
    "gross-wilczek1973",
    "politzer1973",
    "georgi-quinn-weinberg1974",
  ],
  tags: [
    "koszul-duality",
    "asymptotic-freedom",
    "weinberg-angle",
    "dark-baryon",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "85-dps proton-pinned comparison boundary summary for `thm:nonabelian-koszul-and-generic-strand-pullback`, backed by `computations/standard_model/generic-strand-pullback-bsm.witness.json` and `computations/standard_model/nonabelian-koszul-af-and-wdark-adm.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` float64).",
    },
  ],
});
