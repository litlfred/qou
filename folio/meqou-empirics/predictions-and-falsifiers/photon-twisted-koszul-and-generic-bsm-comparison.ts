import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-twisted-koszul-and-generic-bsm-comparison",
  title:
    "Photon-twisted Koszul shifts, excluded fourth-generation and Pati--Salam deformations, and open sterile dark-baryon windows at 85 dps",
  interprets:
    "meqou-foundations:thm:twisted-koszul-and-parametric-width-pullback",
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/generic_bsm_empirical_sandbox_probe.py",
    witness: [
      "computations/standard_model/generic-bsm-empirical-sandbox.witness.json",
    ],
  },
  uses: [
    "meqou-foundations:thm:twisted-koszul-and-parametric-width-pullback",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "codata2022",
    "lep-ewg2006",
    "pdg2024",
    "desi2024-bao",
  ],
  tags: [
    "koszul-duality",
    "photon",
    "z-width",
    "bsm-exclusion",
    "dark-baryon",
    "sterile-neutrino",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "85-dps proton-pinned comparison boundary summary for `thm:photon-twisted-koszul-and-generic-bsm-pullback`, backed by `computations/standard_model/generic-bsm-empirical-sandbox.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` float64).",
    },
  ],
});
