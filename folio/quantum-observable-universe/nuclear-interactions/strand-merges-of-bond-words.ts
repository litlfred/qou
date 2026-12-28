import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strand-merges-of-bond-words",
  title: "A word of $w$ vertices $\\sigma_i\\sigma_{i+1}^{-1}$ merges at most $2w$ strand cycles, and always an even number",
  lean: { ref: "qou:QOU.Nuclear.StrandRoutingVertexBound.strand_merges_every_item" },
  proofs: ["prf:strand-merges-of-bond-words"],
  uses: ["prop:vertex-words-carry-no-strand-sign"],
  tags: ["strand-routing", "permutation", "cycle-count", "nuclear-binding"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.StrandRoutingVertexBound.strand_merges_every_item (QOU/Nuclear/StrandMergesEveryItem.lean); before, it named merges_word_le only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, bond-network cluster). Lean, sorry-free: `StrandRoutingVertexBound.merges_word_le` and `StrandRoutingMergeCount.even_merges_of_vertex_word` with `sign_vertex` (part a), `mul_merges_le_card_of_cycle_le` and `two_mul_merges_le_of_involution` (b), `merges_add_one_le`, `merges_finRotate`, `pair_rule_half_of_ceiling` (c and the count for 3A strands). `merges_add_cycleCount` identifies the two definitions of the count." },
  ],
});
