import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bond-factor-tree-vs-cycle",
  title: "A bond's trace factor is the same on every tree bond and different on a cycle-closing bond",
  lean: { ref: "qou:QOU.Nuclear.BondFactorTreeVsCycle.bond_factor_tree_vs_cycle_statement" },
  uses: ["conj:bond-share-is-contact-count"],
  cites: ["jones1987"],
  tags: ["nuclear-binding", "markov-trace"],
  proofs: ["prf:bond-factor-tree-vs-cycle"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Part (3), cycles of every length, added on owner card tap 18:28:56Z, option \"Add as part (3)\" (thread \"Prove or restate the bond-share conjecture\"). Probe amendment 1 checked k = 3, 4, 5 exactly." },
    { kind: "status", date: "2026-12-15", body: "Owner card tap 17:11:06Z (thread \"Prove or restate the bond-share conjecture\"), option \"Split: proved + W6 choice\". Lean: `tr_bond_fresh`, `tr_bond_fresh_inv`, `tr_bond_fresh_indep`, `tr_close_cycle`, `tr_double_bond`, `close_cycle_defect_ne_zero_corpus` in `QOU/Nuclear/BondShareTreeVsCycle.lean`; part (3) `tr_close_cycle_length_q`, `corpus_zinv_ratio` in `QOU/Nuclear/BondShareCycleLength.lean`. Preregistered exact probe: `computations/probes/bond_share_tree_vs_cycle/`." },
  ],
});
