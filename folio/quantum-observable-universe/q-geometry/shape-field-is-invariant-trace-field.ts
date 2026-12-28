import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shape-field-is-invariant-trace-field",
  title: "The shapes of an ideal triangulation generate the invariant trace field",
  lean: { ref: "qou:InvariantTraceField.Triangulation.shapeField_eq_traceField" },
  proofs: ["prf:shape-field-is-invariant-trace-field"],
  uses: [],
  cites: ["neumann-reid"],
  tags: ["shape-field", "invariant-trace-field", "ideal-triangulation", "cross-ratio", "figure-eight-knot", "five-two"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean `qou-nrsf`. Lean, sorry-free, no axiom beyond Lean's standard three, over every commutative ring. In `MathlibExt/InvariantTraceField.lean`: item 1 is `Triangulation.tr_mem_of_shapes`, item 2 is `Triangulation.shape_mem_of_traces`, item 3 is `Triangulation.shapeField_eq_traceField` and `Triangulation.shapeField_eq`, item 4 is `Triangulation.ofPairings` and `shapeField_of_pairings`. Item 5 is `FigureEight.traceField_eq` in `MathlibExt/InvariantTraceFieldFigureEight.lean`, item 6 is `FiveTwo.traceField_eq` in `MathlibExt/InvariantTraceFieldFiveTwo.lean`.",
    },
  ],
});
