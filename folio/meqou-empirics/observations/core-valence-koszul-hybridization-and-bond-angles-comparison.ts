import { remark } from "../../schema/builders";

export default remark({
  label: "rem:core-valence-koszul-hybridization-and-bond-angles-comparison",
  title:
    "Twelve-hydride Rows 2--5 bond-angle atlas, inner d-shell Schur exclusion control, and tetrahedral water cooperativity at 85 dps",
  interprets:
    "meqou-standard-model:thm:core-valence-koszul-hybridization-and-bond-angles",
  lean: {
    ref: "qou:QOU.Molecular.VSEPRClassificationH2SOrthogonalityAndZeroFitLVapBridge.Row3CoreValenceOrthogonalityPremise",
    validation: "not_checked",
  },
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/chemistry/core_valence_koszul_hybridization_and_bond_angles_probe.py",
    witness: [
      "computations/chemistry/core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json",
    ],
  },
  uses: [
    "meqou-standard-model:thm:core-valence-koszul-hybridization-and-bond-angles",
    "meqou-standard-model:prop:kutzelnigg-hybridization-and-zero-fit-lvap",
    "meqou-standard-model:def:h2o-molecular-braid",
    "meqou-standard-model:thm:row2-coulson-bent-and-bcs-alpha-preformation",
  ],
  cites: [
    "codata2022",
    "bent1961",
    "kutzelnigg1984",
    "pauling1931",
    "pauling1932",
    "clementi-raimondi1963",
  ],
  tags: [
    "koszul-duality",
    "hybridization",
    "kutzelnigg",
    "bents-rule",
    "bond-angle",
    "hydrogen-bond-cooperativity",
    "water-latent-heat",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "85-dps proton-pinned comparison boundary summary for `thm:core-valence-koszul-hybridization-and-bond-angles`, backed by `computations/chemistry/core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` float64). Separates unconditional coupled core-valence Koszul algebra cleanly from the conditional Pauling directional hybrid functional, liquid-water `[2]_{q_0} - 1` cooperativity identification, and remaining `-0.29%` thermal/anharmonic residual.",
    },
  ],
});
