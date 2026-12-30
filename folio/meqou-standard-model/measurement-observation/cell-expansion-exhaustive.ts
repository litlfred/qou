import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:cell-expansion-exhaustive",
  title: "The cell expansion of an observable is exhaustive and unique",
  tags: ["cell-expansion", "mobius-inversion", "completeness", "uniqueness"],
  uses: ["def:cell-term"],
  lean: { ref: "qou:QOU.Core.CellExpansion.cell_expansion_exhaustive", validation: "not_checked" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Core.CellExpansion.cell_expansion_exhaustive. Axioms propext, Classical.choice, Quot.sound at most. Issue #21117." },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "**Proved sorry-free, Mathlib only.** `QOU.Core.CellExpansion.sum_cellTerm` " +
        "(exhaustive), `cellTerm_unique` (unique), `cellTerm_cellSum` (a sum over a cell " +
        "family has exactly its weights as cell terms), `cellTerm_residual_off_family` " +
        "(missing cells are the residual's cell terms). Axioms: propext, Classical.choice, " +
        "Quot.sound. Owner request 2026-12-11: \"that should be lean proved to be exhaustive " +
        "and put in paper\".",
    },
  ],
});
