import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:cell-expansion-connected",
  title: "Separable observables are exactly those whose cell terms live on connected clusters",
  tags: ["cell-expansion", "connected-cluster", "linked-cluster", "separability"],
  uses: ["def:cell-term", "thm:cell-expansion-exhaustive"],
  lean: { ref: "qou:QOU.Core.CellExpansion.separable_iff_cellTerm", validation: "not_checked" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "**Proved sorry-free, Mathlib only.** `separable_iff_cellTerm`, with " +
        "`sum_connected_cellTerm` (the connected expansion), `cellTerm_split_eq_zero` and " +
        "`cellTerm_map_equiv` (shape invariance). The apartness is any hereditary relation; " +
        "`PairApart` gives the lattice-adjacency case, and split sublinks give the link case.",
    },
  ],
});
