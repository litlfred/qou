import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pauli-ladder-vacuum-scalar",
  title: "The Pauli ladder is the lowest exponent of a closed antisymmetric state",
  lean: { ref: "qou:QOU.Nuclear.PauliLadderVacuumScalar.pauli_ladder_every_item" },
  uses: ["meqou-geometry-and-mass:prop:exclusion-channel-distinct-level-minimum", "meqou-foundations:rem:exclusion-forces-convention-d", "meqou-foundations:cor:vacuum-ring"],
  tags: ["nuclear-binding", "pauli"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Nuclear.PauliLadderVacuumScalar.pauli_ladder_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21232." },
    { kind: "note", date: "2026-12-18", body: "Lean QOU.Nuclear.PauliLadderVacuumScalar: two_mul_sum_ge, two_mul_sum_range, ladder_from_two_labels. Carl 16:29Z \"Pauli ladder,,, operator on vacuum ring?\" and 16:47Z \"try\". Bean qou-h1e0." },
  ],
});
