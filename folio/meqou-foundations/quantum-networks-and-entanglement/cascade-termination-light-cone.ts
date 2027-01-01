import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cascade-termination-light-cone",
  renamedFrom: ["meqou-annexes:prop:cascade-termination-light-cone"],
  title: "Cascades of improving moves terminate under a potential, and synchronous local updates have a light cone",
  lean: { ref: "qou:QOU.Optimization.ChainReaction.cascade_termination_light_cone",
    validation: "not_checked",
  },
  proofs: ["prf:cascade-termination-light-cone"],
  tags: ["potential-function", "termination", "local-search", "light-cone", "synchronous-update"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Optimization.ChainReaction.cascade_termination_light_cone. Axioms propext, Classical.choice, Quot.sound at most. Issue #21157." },
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/ChainReaction.lean, no sorry and no axiom. Part 1 is exists_stable_of_potential (also exists_product); part 2 is isProduct_of_stable; part 3 is potential_drop and no_infinite_cascade; part 4 is light_cone. Stable, IsProduct and Reach are definitions. Part 5 is cascade_length_le and part 6 is exists_potential_iff and exists_potential_of_strictOrder (bean qou-barw, 2026-12-27)." },
  ],
});
