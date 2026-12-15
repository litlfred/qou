import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bond-factor-tree-vs-cycle",
  title: "A bond's trace factor is the same on every tree bond and different on a cycle-closing bond",
  lean: { ref: "qou:QOU.Nuclear.BondShareTreeVsCycle.tr_bond_fresh" },
  uses: ["conj:bond-share-is-contact-count"],
  cites: ["jones1987"],
  tags: ["nuclear-binding", "markov-trace"],
  proofs: ["prf:bond-factor-tree-vs-cycle"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Owner card tap 17:11:06Z (thread \"Prove or restate the bond-share conjecture\"), option \"Split: proved + W6 choice\". Lean: `tr_bond_fresh`, `tr_bond_fresh_inv`, `tr_bond_fresh_indep`, `tr_close_cycle`, `tr_double_bond`, `close_cycle_defect_ne_zero_corpus` in `QOU/Nuclear/BondShareTreeVsCycle.lean`. Preregistered exact probe: `computations/probes/bond_share_tree_vs_cycle/`." },
  ],
});
