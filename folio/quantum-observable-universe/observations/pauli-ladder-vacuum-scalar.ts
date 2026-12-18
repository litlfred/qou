import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pauli-ladder-vacuum-scalar",
  title: "The Pauli ladder is the lowest exponent of a closed antisymmetric state",
  lean: { ref: "qou:QOU.Nuclear.PauliLadderVacuumScalar.two_mul_sum_ge" },
  uses: ["rem:exclusion-forces-convention-d", "cor:vacuum-ring"],
  tags: ["nuclear-binding", "pauli"],
  authorNotes: [
    { kind: "note", date: "2026-12-18", body: "Lean QOU.Nuclear.PauliLadderVacuumScalar: two_mul_sum_ge, two_mul_sum_range, ladder_from_two_labels. Carl 16:29Z \"Pauli ladder,,, operator on vacuum ring?\" and 16:47Z \"try\". Bean qou-h1e0." },
  ],
});
