import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cell-expansion-exhaustive",
  title: "Proof that the cell expansion is exhaustive and unique",
  lean: { ref: "qou:QOU.Core.CellExpansion.cell_expansion_exhaustive" },
  uses: ["thm:cell-expansion-exhaustive", "def:cell-term"],
  tags: ["mobius-inversion", "inclusion-exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: Every step is a finite rearrangement of finite sums, and the Lean proof follows these lines." },
  ],
});
