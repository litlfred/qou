import { remark } from "../../schema/builders";

export default remark({
  label: "rem:proton-twelve-koszul-augmentation-and-cusp-neutrality-comparison",
  title:
    "Conserved-sum proton--muon test, Form-C fine-structure exclusion of non-degree-zero offsets, and heavy-hadron diquark spectroscopy at 85 dps",
  interprets:
    "meqou-standard-model:thm:proton-twelve-koszul-augmentation-and-cusp-neutrality",
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/cusp_neutrality_and_cross_sector_koszul_bridge_probe.py",
    witness: [
      "computations/standard_model/proton-twelve-koszul-augmentation-bridge.witness.json",
      "computations/standard_model/cusp-neutrality-and-cross-sector-koszul-bridge.witness.json",
    ],
  },
  uses: [
    "meqou-standard-model:thm:proton-twelve-koszul-augmentation-and-cusp-neutrality",
    "meqou-standard-model:prop:proton-identity-second-mass-functional",
    "meqou-standard-model:rem:proton-muon-subtraction-offset-twelve-instance",
    "rem:proton-muon-stokes-ahat-and-factor-two-comparison",
  ],
  cites: [
    "codata2022",
    "pdg2024",
    "gueritaud2006",
    "futer-kalfagianni-purcell2010",
    "derujula-georgi-glashow1975",
  ],
  tags: [
    "koszul-duality",
    "proton-mass",
    "muon-mass",
    "cusp-neutrality",
    "heavy-baryons",
    "diquarks",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "85-dps proton-pinned comparison boundary summary for `thm:proton-twelve-koszul-augmentation-and-cusp-neutrality`, backed by `computations/standard_model/proton-twelve-koszul-augmentation-bridge.witness.json` and `computations/standard_model/cusp-neutrality-and-cross-sector-koszul-bridge.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, `uses_F30_external_PDG_hadrons = false`, `0` float64). Keeps the remaining unit-weight boundary premise on the 12 Rule-M tetrahedra and the continuum pole-mass / constituent-diquark inputs explicitly conditional.",
    },
  ],
});
