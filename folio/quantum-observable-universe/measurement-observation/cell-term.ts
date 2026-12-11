import { definition } from "../../schema/builders";

export default definition({
  label: "def:cell-term",
  defines: ["cell-term", "connected-cluster", "separable-observable"],
  title: "Cell term of an observable",
  tags: ["cell-expansion", "mobius-inversion", "cumulant", "cluster-expansion"],
  lean: { ref: "qou:QOU.Core.CellExpansion.cellTerm", validation: "not_checked" },
});
