import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:b1-figure-eight-row",
  renamedFrom: ["prop:b1-figure-8-row-theorem", "conj:b1-figure-8-row-theorem"],
  title: "Quantum trace evaluation of the Temperley--Lieb idempotent $e_{(2,2)}$ and figure-eight volume limit",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.figure_eight_row_every_item", validation: "leanok" },
  proofs: ["prf:b1-figure-eight-row"],
  uses: ["thm:ideal-tetrahedron-volume", "thm:figure-eight-complement"],
  tags: ["figure-8-knot", "temperley-lieb", "quantum-dilogarithm", "hyperbolic-volume"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.figure_eight_row_every_item. The last sentence of the page, over commutative rings, is QOU.BraidKnot.FigureEightRow.cell_two_two_every_item (with Li2qC and symQInt by definition for item 1). Axioms propext, Classical.choice, Quot.sound at most. Issue #21289." },
  ],
});
