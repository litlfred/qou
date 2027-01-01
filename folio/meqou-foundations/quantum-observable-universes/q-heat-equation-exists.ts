import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "lean.ref now names exists_solution_both, the conjunction of exists_solution (divided powers, any commutative ring) and exists_solution_ordinary (ordinary series when every n! is a unit), so the linked declaration covers both claims of the statement (owner card 2026-12-22, \"Link a combined theorem\"). No statement change." },
    { kind: "status", date: "2026-12-15", body: "Proved in ring-first Lean and restored to a proposition (owner card 2026-12-15, option A \"Prove all four, restore propositions\"; issue #14544; bean qou-q8wh). A divided-power series is kept as its coefficient sequence, on which the time derivative is the shift (dpDeriv); exists_solution gives the solution u_n = (-Delta)^n u_0 over any commutative ring, and exists_solution_ordinary the ordinary series with n! c_n = (-Delta)^n u_0 when every n! is a unit. The statement is now in divided powers, so the hypothesis that n! is invertible is needed only for the ordinary-series form. The conjecture form, its notes and the former vacuous Lean are in the Recycle Bin at fsh-guts/retired-blocks/quantum-observable-universes/2026-12-15-qlog-qheat-conjecture-form/." },
  ],
  label: "prop:q-heat-equation-exists",
  renamedFrom: ["conj:q-heat-equation-exists"],
  title: "Existence of a formal solution of the $q$-heat equation with given initial data",
  lean: { ref: "qou:QOU.QHeatEquation.exists_solution_both",
    validation: "not_checked",
  },
  uses: ["def:q-heat-equation"],
  proofs: ["prf:q-heat-equation-exists"],
  tags: ["existence", "q-heat-equation", "well-posedness"],
});
