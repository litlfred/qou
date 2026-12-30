import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bonded-tree-trace",
  title: "A nucleus whose bonds form a tree has the same trace for every routing of the bonds",
  lean: { ref: "qou:QOU.Nuclear.BondedNucleusElement.bonded_tree_every_item" },
  proofs: ["prf:bonded-tree-trace"],
  uses: ["prop:bond-factor-tree-vs-cycle", "prop:nucleon-word-sector-trace"],
  cites: ["jones1987"],
  tags: ["nuclear-binding", "markov-trace", "cup-cap", "tree"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.BondedNucleusElement.bonded_tree_every_item (QOU/Nuclear/BondedTreeEveryItem.lean); before, it named one part only. The tree X_n is bondedTree with the nucleon words as blocks. Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, bond-network cluster). Lean, sorry-free: `BondedNucleusElement.bondAt_sq`, `tr_bondAt` (part a), `tr_bondedElement` (b), `tr_bondedElement_corpus` (c), `triton_helion_bonded` (the remark on the triton and the helion). `tr_bondedTree` is the same for any blocks in their own strand windows." },
  ],
});
