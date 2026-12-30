import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:b1-figure-8-row-theorem",
  renamedFrom: ["conj:b1-figure-8-row-theorem"],
  title: "The trace evaluation at the figure-8 row",
  lean: {
    ref: "qou:QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.figure_eight_row_every_item",
    validation: "leanok",
  },
  proofs: ["prf:b1-figure-8-row-theorem"],
  uses: ["meqou-geometry-and-mass:thm:ideal-tetrahedron-volume", "meqou-geometry-and-mass:thm:figure-eight-complement"],
  tags: ["B1-discharge", "figure-8-knot", "temperley-lieb", "quantum-dilogarithm"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.figure_eight_row_every_item. The last sentence of the page, over commutative rings, is QOU.BraidKnot.FigureEightRow.cell_two_two_every_item (with Li2qC and symQInt by definition for item 1). Axioms propext, Classical.choice, Quot.sound at most. Issue #21289." },
    { kind: "status", date: "2026-12-22", body: "Restated from conj: to prop: (owner card 2026-12-22, \"Make it a proposition\"; bean qou-me6g). The conjecture assumed the trace evaluation; it is now proved, and the period-class claim moved to rem:b1-figure-8-row-depth-reading. The Lean theorem is stated for any algebra with Temperley--Lieb elements of loop value q + 1/q and a cyclic functional counting loops; MathlibExt.TLTwoTwo proves that the idempotent is central, idempotent and the unit on the ideal, and gives a rank-two model. The volume of the figure-eight complement is cited, not formalised." },
  ],
});
