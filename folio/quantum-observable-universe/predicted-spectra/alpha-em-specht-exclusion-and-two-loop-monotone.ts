import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alpha-em-specht-exclusion-and-two-loop-monotone",
  lean: {
    ref: "qou:QOU.StandardModel.AlphaEmSpechtAndTwoLoopBlock.alpha_em_specht_exclusion_and_two_loop_monotone_statement",
    validation: "leanok",
  },
  title:
    "Irreducible Specht hook-length exclusion of $[9]_q[10]_q$, strict $[110/100, 112/100]$ Form-B monotonicity, and algebraic two-loop Bloch-$B_3$ reduction",
  uses: [
    "def:quantum-observable-universe",
    "def:aether-parameter",
    "prop:em-coupling-projection",
    "conj:em-coupling-bring-zero-mode",
    "conj:photon-ir-zero-mode-bring",
  ],
  cites: [
    "dipper-james1986",
    "jones1987",
    "suslin1991",
    "bloch2000",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/alpha_em_specht_and_form_b_c_monotone_probe.py",
    witness:
      "computations/probes/alpha-em-specht-and-form-b-c-monotone-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:alpha-em-specht-exclusion-and-two-loop-monotone"],
  tags: [
    "alpha-em",
    "fine-structure",
    "specht-module",
    "hook-length",
    "monotonicity",
    "bloch-group",
    "two-loop",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-11", body: "conj:em-coupling-bring-zero-mode and conj:photon-ir-zero-mode-bring were propositions until 2026-12-11 (result-completeness drain). The statement cites them only as context for the coupling formula; its items are statements about Specht modules and quantum integers that do not depend on them." },
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Proved constructively over `ℕ`, `ℤ`, `ℚ`, `[CommRing R]`, and strict ordered `[CommRing S]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`/`[Field]` imports, `outside boundary: 0`) across `QOU/StandardModel/AlphaEmSpechtHookExclusion90.lean` (`mem_partitions_iff_isPartition`, `partitions_nine_ten_plancherel_and_divisibility`, `spechtDim_nine_ne_90_of_isPartition`, `spechtDim_ten_eq_90_iff_of_isPartition`, `parabolic_and_bigon_realize_tree`, `qHookProdU_six_four_eq_conj`, `specht_six_four_cleared_qhook_defect`, `specht_six_four_and_conj_strict_excess_ordered`, `no_specht_nine_or_ten_matches_tree_identically`) and `QOU/StandardModel/AlphaEmFormBMonotonicityAndTwoLoop.lean` (`em_tree_nine_chord_expansion`, `emTreeLaurentDeriv_ge_90_and_pos`, `emTreeU_strictMono_and_secant_ge_90`, `emClearedCubicDerivA_pos_and_strictMono_above`, `formB_loop_chord_identity`, `formB_strictMono_in_q_ordered`, `formB_band_110_112_uniqueness_and_monotonicity_rat`, `algebraicTwoLoop_iff_cleared_deltaReq`, `unpinned_twoLoop_envelope_iff_ge_formB_rat`, `skein_vertex_and_connected_cumulant_dichotomy`, `alpha_em_band_and_multi_arm_separation_cuts`, and `alpha_em_specht_and_two_loop_monotone_package`), addressing `ACCURACY.md` §5.1 #2 and beans `qou-l4t2`, `qou-aemx`, and `qou-q0pl`.",
    },
  ],
});
