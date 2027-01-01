import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:invariant-cell-empty-or-full",
  title: "Only the empty and the full cell have an invariant antisymmetric state",
  lean: { ref: "qou:QOU.Nuclear.QuartetCellInvariant.cell_invariant_iff" },
  proofs: ["prf:invariant-cell-empty-or-full"],
  tags: ["nuclear-binding", "wigner-quartet", "exterior-algebra"],
});
