import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-heat-equation-unique",
  renamedFrom: ["rem:q-heat-equation-unique-argument"],
  title: "Proof of uniqueness of the formal solution of the $q$-heat equation",
  uses: ["prop:q-heat-equation-unique"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "The argument is the human version of the Lean in q-heat-equation-unique.lean (issue #14544): exists_unique (induction on the coefficient index), exists_unique_ordinary (cancelling the unit n + 1), comm_of_invariant and proj_solution. The previous remark (real-time uniqueness through d/dt of exp(t Delta) u(t)) is in the Recycle Bin at fsh-guts/retired-blocks/quantum-observable-universes/2026-12-15-qlog-qheat-conjecture-form/." },
  ],
  lean: { ref: "qou:QOU.QHeatEquation.q_heat_equation_unique_every_item" },
});
