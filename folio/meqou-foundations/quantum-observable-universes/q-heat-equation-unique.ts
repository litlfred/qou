import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QHeatEquation.q_heat_equation_unique_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21205." },
    { kind: "status", date: "2026-12-15", body: "Proved in ring-first Lean and restored to a proposition (owner card 2026-12-15, option A \"Prove all four, restore propositions\"; issue #14544; bean qou-mpxa). The statement is now the formal (divided-power) initial-value problem over a commutative ring: exists_unique, exists_unique_ordinary, comm_of_invariant (a projection with invariant range and kernel commutes with Delta) and proj_solution (each component is the solution with the projected datum). The former real-time statement (differentiable curves in finite-dimensional complex V_j, matrix exponential) is not part of the proposition; it is in the Recycle Bin, with the former conjecture form, its notes and the vacuous Lean, at fsh-guts/retired-blocks/quantum-observable-universes/2026-12-15-qlog-qheat-conjecture-form/." },
  ],
  label: "prop:q-heat-equation-unique",
  renamedFrom: ["conj:q-heat-equation-unique"],
  title: "Uniqueness of the formal solution of the $q$-heat equation, component by component",
  lean: { ref: "qou:QOU.QHeatEquation.q_heat_equation_unique_every_item",
    validation: "not_checked",
  },
  uses: ["prop:q-heat-equation-exists"],
  proofs: ["prf:q-heat-equation-unique"],
  tags: ["uniqueness", "q-heat-equation"],
});
