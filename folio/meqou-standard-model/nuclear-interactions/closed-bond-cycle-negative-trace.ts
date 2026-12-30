import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closed-bond-cycle-negative-trace",
  title: "A bond that closes a cycle can make the trace of a bonded word negative",
  lean: { ref: "qou:QOU.Nuclear.BondWordReadingsTrace.closed_bond_cycle_every_item" },
  proofs: ["prf:closed-bond-cycle-negative-trace"],
  uses: ["prop:bond-factor-tree-vs-cycle", "prop:bonded-tree-trace"],
  tags: ["nuclear-binding", "markov-trace", "cup-cap", "cycle"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.BondWordReadingsTrace.closed_bond_cycle_every_item (QOU/Nuclear/ClosedBondCycleEveryItem.lean); before, it named tr_ggE_neg only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, bond-network cluster). Lean, sorry-free: (a) `BondWordReadingsTrace.tr_EE`, `tr_EEE`, `tr_ggE`, `tr_EEg`, `tr_ggE_neg`, `tr_EEg_neg`, `close_factor_E`; (b) `VacuumRingStrandCycle.trace_cycle_pos`, `trace_cycle_neg`. Owner ruling 2026-12-07: the bond is the cup-cap q - sigma." },
  ],
});
