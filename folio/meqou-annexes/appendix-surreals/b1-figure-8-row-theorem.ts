import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:b1-figure-8-row-theorem",
  renamedFrom: ["conj:b1-figure-8-row-theorem"],
  title: "The trace evaluation at the figure-8 row",
  lean: {
    ref: "qou:QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.trace_evaluation",
    validation: "leanok",
  },
  proofs: ["prf:b1-figure-8-row-theorem"],
  uses: ["meqou-geometry-and-mass:prop:b1-figure-eight-row", "meqou-geometry-and-mass:thm:ideal-tetrahedron-volume", "meqou-geometry-and-mass:thm:figure-eight-complement"],
  tags: ["B1-discharge", "figure-8-knot", "temperley-lieb", "quantum-dilogarithm"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated from conj: to prop: (owner card 2026-12-22, \"Make it a proposition\"; bean qou-me6g). The conjecture assumed the trace evaluation; it is now proved, and the period-class claim moved to rem:b1-figure-8-row-depth-reading. The Lean theorem is stated for any algebra with Temperley--Lieb elements of loop value q + 1/q and a cyclic functional counting loops; MathlibExt.TLTwoTwo proves that the idempotent is central, idempotent and the unit on the ideal, and gives a rank-two model. The volume of the figure-eight complement is cited, not formalised." },
  ],
});
