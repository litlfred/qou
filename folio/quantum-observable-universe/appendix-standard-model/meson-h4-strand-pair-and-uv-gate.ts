import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-h4-strand-pair-and-uv-gate",
  title: "Stiefel and Schur ratios do not give [3]_q[4]_q; minimal-degree twelve-dimensional channel; endpoint gap",
  lean: { ref: "qou:QOU.EightfoldWay.MesonH4StrandPairAndUvGate.no_schur3_v4_over_v3_eq_3x4" },
  uses: ["thm:weinberg-rg-and-strange-meson-channel", "prop:meson-twelve-dim-channels"],
  tags: ["standard-model", "meson", "kaon", "quantum-dimension", "schur-functor", "exclusion", "uv-endpoint"],
  proofs: ["prf:meson-h4-strand-pair-and-uv-gate"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 3). Covers MesonH4StrandPairAndUvGate (`qFactU_four_eq_two_mul_3x4`, `qBalU_two_rat`, `stiefel_h4_vs_h3_ne_3x4_at_two`, `schur3_v4_over_v3_classical_twelve_iff`, `no_schur3_v4_over_v3_eq_3x4`, `unique_min_degree_twelve_channel`, `reeb_sub_planck_uv_eq_habiro_norm`). Inputs flagged: k_min is a definition; the Stiefel and Schur readings name the products, the Lean states only the cleared polynomial identities and non-identities; the non-identities do not exclude equality at particular q; 1 + ħ_q as the meson EM endpoint is a selected premise. Overlap: the [4]_q! factorisation of item 1, the conclusion of item 3 (under a different hypothesis) and the first two equalities of item 4 are already in thm:weinberg-rg-and-strange-meson-channel; the prose marks which parts are new. The module docstring's value 17/5 for [4]_2/[2]_2 is not stated in the Lean and is not quoted. Sorry-free; any commutative ring with q a unit, ℕ, ℚ." },
  ],
});
