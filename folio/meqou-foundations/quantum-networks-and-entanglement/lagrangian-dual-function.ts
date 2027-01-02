import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lagrangian-dual-function",
  renamedFrom: ["meqou-annexes:prop:lagrangian-dual-function"],
  title: "The Lagrangian dual function of a finite candidate set over an ordered ring: concavity, supergradients and a Polyak-type step",
  lean: { ref: "qou:QOU.Optimization.LagrangianCollisionFlow.lagrangian_dual_function",
    validation: "not_checked",
  },
  cites: ["rockafellar1970", "boyd-vandenberghe-2004"],
  proofs: ["prf:lagrangian-dual-function"],
  tags: ["lagrangian-dual", "supergradient", "concavity", "ordered-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Optimization.LagrangianCollisionFlow.lagrangian_dual_function. Axioms propext, Classical.choice, Quot.sound at most. Issue #21157." },
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/LagrangianCollisionFlow.lean, no sorry and no axiom. Part 1 is dual_le and exists_active; part 2 is dual_concave; part 3 is isSupergradient, with incidence_points_to_optimum and incidence_points_strictly for the two consequences; part 4 is step_shrinks_distance (named by lean.ref); part 5 is active_of_mem_cell (dual, Active and cell are defs). The archimedean openness results live in the separate module LagrangianCollisionFlowReal and are not stated here." },
  ],
});
