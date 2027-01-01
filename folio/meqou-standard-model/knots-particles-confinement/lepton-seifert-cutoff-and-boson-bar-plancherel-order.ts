import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order",
  lean: {
    ref: "qou:QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12.zh_swap_falsification_certificate",
    validation: "leanok",
  },
  title:
    "Charged-lepton $g \\in \\{1, 2, 3\\}$ Bring--Adams ribbon cutoff, $T(2, 8)$ bar-parity separation $(B \\in A_-, H \\in A_+)$, and two-row Plancherel $Z \\leftrightarrow H$ permutation falsification",
  uses: [
    "meqou-foundations:def:aether-parameter",
    "def:lepton",
    "ident:electroweak-higgs-torus-link-triplet",
  ],
  cites: [
    "murasugi1996",
    "wenzl1988",
    "geckpfeiffer2000",
    "georgi-quinn-weinberg1974",
    "sirlin1980",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/ntable_tier2_n12_boson_swap_audit_probe.py",
    witness:
      "computations/standard_model/ntable-tier2-n12-boson-swap-audit.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:lepton-seifert-cutoff-and-boson-bar-plancherel-order"],
  tags: [
    "lepton",
    "electroweak",
    "higgs",
    "plancherel-measure",
    "seifert-genus",
    "bar-involution",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/StandardModel/LeptonLadderSeifertRibbonGenusCutoffN5.lean` (`stabilised_charged_lepton_b3_seifert_invariants`, `unbounded_bring_subsaturation_and_fermion_boson_genus_shift`, `adamsChebyshevV_comp`, `n5_charged_lepton_cutoff_at_g_eq_3_iff`, `photon_connector_s3_order_three_and_generation_steps`) and `QOU/StandardModel/BosonLadderWeinbergBarGradingAndPlancherelN12.lean` (`t28_bar_grading_separates_b_and_h_and_blocks_sector_swap`, `plancherelTwoP_steps_and_strict_monotonicity_2_4_6_8`, `ocneanuTwoRowCleared_partition_and_strict_monotonicity`, `unique_monotone_carrier_permutation_4_6_8`, `inverted_wz_permutations_violate_weinberg_universally`, `zh_swap_falsification_certificate`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters) in `computations/standard_model/ntable-tier2-n12-boson-swap-audit.witness.json` and `computations/standard_model/ntable-tier1-n5-lepton-cutoff.witness.json`.",
    },
  ],
});
