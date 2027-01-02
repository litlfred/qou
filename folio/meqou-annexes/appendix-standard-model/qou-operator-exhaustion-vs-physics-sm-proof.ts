import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-operator-exhaustion-vs-physics-sm",
  of: "thm:qou-operator-exhaustion-vs-physics-sm",
  title:
    "Proof of set-theoretic comparison between the exhausted $\\Lambda^{\\mathrm{even}} K^5$ operator catalog $\\mathcal{O}_{\\mathrm{QOU}}$ and the $25$-term minimal and $27$-term massive-neutrino Physics Standard Model operator algebras",
  uses: [
    "thm:qou-operator-exhaustion-vs-physics-sm",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:gauge-action-groupoid",
    "prop:even-strand-generation",
    "meqou-foundations:prop:levi-grading-fermat-cubic",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "meqou-geometry-and-mass:thm:nearest-neighbor-skew-cayley-su3",
    "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.StandardModelCompletenessAndObstructions.qou_operator_exhaustion_vs_physics_sm_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `[Field]`, `0` `ℝ/ℂ`) in `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean`: Item 1 via `even_exterior_k5_weyl_count_16` and `anomaly_cancellation_cleared_identities`; Item 2 via `qou_vs_physics_sm_operator_set_comparison` and `exhaustive_matter_higgs_singlets_d4_and_d5`; Item 3 via `qou_minus_physics_sm27_type_b_second_doublet`, `qou_minus_physics_sm27_threshold_contact_jets`, and `qou_minus_physics_sm27_local_q_skein_dispersion`; Item 4 via `balanced_q9_sub_three_q3_factorization`, `qou_forbids_fourth_odd_torus_generation`, `nearest_neighbor_skew_cayley_real_det`, and `qou_forbids_nonzero_tree_theta_qcd`.",
    },
  ],
});
