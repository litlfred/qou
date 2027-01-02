import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:edge-share-closed-tetrahedron",
  title: "The trace of the closed tetrahedron forces the edge share one half",
  lean: { ref: "qou:QOU.Nuclear.EdgeShareRulesClosedQuartet.closed_tetrahedron_share" },
  uses: ["def:one-cell-edge-share-rule", "meqou-empirics:conj:edge-share-markov-power-uncapped"],
  tags: ["nuclear-binding", "edge-share"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Lean QOU.Nuclear.EdgeShareRulesClosedQuartet: reproduces_iff (item 1), oneCell_reproduces_iff (item 2), uncapped_not_reproduces (item 3); the trace value is QOU.Nuclear.QuartetCellShareInvariant.tau_bondSum and the sum of the six bonds QOU.Nuclear.QuartetBondSumHalf.six_bond_sum. Bean qou-5mph." },
  ],
});
