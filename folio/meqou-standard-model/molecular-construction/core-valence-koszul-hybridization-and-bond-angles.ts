import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:core-valence-koszul-hybridization-and-bond-angles",
  title:
    "Coupled core--valence Koszul hybridization switch, Pauling--Coulson barrier monotonicity, and tetrahedral hydrogen-bond cooperativity",
  lean: {
    ref: "qou:QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge.core_valence_koszul_hybridization_and_cooperativity_package",
    validation: "leanok",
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
    "prop:shell-capacity-self-square",
    "def:h2o-molecular-braid",
    "prop:h2o-bond-angle-shift",
    "prop:symmetric-block-domain-weight",
    "prop:kutzelnigg-hybridization-and-zero-fit-lvap",
    "thm:row2-coulson-bent-and-bcs-alpha-preformation",
  ],
  cites: [
    "bent1961",
    "kutzelnigg1984",
    "pauling1931",
    "pauling1932",
  ],
  proofs: ["prf:core-valence-koszul-hybridization-and-bond-angles"],
  tags: [
    "koszul-duality",
    "hybridization",
    "kutzelnigg",
    "bents-rule",
    "bond-angle",
    "hydrogen-bond-cooperativity",
    "water-latent-heat",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked over arbitrary commutative rings and strict linearly ordered commutative rings in `QOU/Molecular/CoreValenceKoszulHybridizationAndBondAnglesBridge.lean` (`core_valence_koszul_hybridization_and_cooperativity_package`, bundling `core_valence_koszul_exact_rank_decomposition`, `spin1_quantum_dim_excess_square`, `row2_to_row5_kutzelnigg_koszul_switch`, `coulson_bent_trace_sum_rule_and_heteroleptic_lock`, `coulson_orthogonality_homopair_factorization`, `heteroleptic_simplex_ratio_exact`, `pauling_coulson_barrier_monotonicity`, `water_k4_koszul_cooperativity_identity`, and `water_k4_koszul_cooperativity_strict_enhancement`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`/`Module`). Certified to 85 decimal places (`q0Anchor = 'proton'`, `selected = 'none'`, `0` float64) in `computations/chemistry/core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json`.",
    },
  ],
});
