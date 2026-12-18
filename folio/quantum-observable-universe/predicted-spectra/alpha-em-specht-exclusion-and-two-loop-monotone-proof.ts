import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alpha-em-specht-exclusion-and-two-loop-monotone",
  of: "prop:alpha-em-specht-exclusion-and-two-loop-monotone",
  title:
    "Proof of irreducible Specht hook-length exclusion, $[110/100, 112/100]$ Form-B monotonicity, and algebraic two-loop Bloch-$B_3$ reduction",
  uses: [
    "prop:alpha-em-specht-exclusion-and-two-loop-monotone",
    "def:quantum-observable-universe",
    "def:aether-parameter",
    "prop:em-coupling-projection",
    "conj:em-coupling-bring-zero-mode",
    "conj:photon-ir-zero-mode-bring",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop.alpha_em_specht_and_two_loop_monotone_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Proved item-by-item in `QOU/StandardModel/AlphaEmSpechtHookExclusion90.lean` and `QOU/StandardModel/AlphaEmFormBMonotonicityAndTwoLoop.lean` (`0` `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`): Item 1 via `mem_partitions_iff_isPartition`, `spechtDim_nine_ne_90_of_isPartition`, `spechtDim_ten_eq_90_iff_of_isPartition`, `specht_six_four_cleared_qhook_defect`, `specht_six_four_and_conj_strict_excess_ordered`, `no_specht_nine_or_ten_matches_tree_identically`, and `parabolic_and_bigon_realize_tree`; Item 2 via `em_tree_nine_chord_expansion`, `symmChordPow_ge_two_and_strictMono`, `emTreeLaurentDeriv_ge_90_and_pos`, and `emTreeU_strictMono_and_secant_ge_90`; Item 3 via `emClearedCubicDerivA_pos_and_strictMono_above`, `formB_loop_chord_identity`, `formB_strictMono_in_q_ordered`, and `formB_band_110_112_uniqueness_and_monotonicity_rat`; Item 4 via `algebraicTwoLoop_iff_cleared_deltaReq`, `unpinned_twoLoop_envelope_iff_ge_formB_rat`, and `skein_vertex_and_connected_cumulant_dichotomy`.",
    },
  ],
});
