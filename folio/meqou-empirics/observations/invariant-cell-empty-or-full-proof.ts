import { proof } from "../../schema/builders";

export default proof({
  label: "prf:invariant-cell-empty-or-full",
  title: "Proof that only the empty and the full cell have an invariant antisymmetric state",
  uses: ["prop:invariant-cell-empty-or-full"],
  lean: { ref: "qou:QOU.Nuclear.QuartetCellInvariant.cell_invariant_iff" },
});
