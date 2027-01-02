import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:b1-figure-eight-row",
  renamedFrom: ["prop:b1-figure-8-row-theorem", "conj:b1-figure-8-row-theorem"],
  title: "Quantum trace evaluation of the Temperley--Lieb idempotent $e_{(2,2)}$ and figure-eight volume limit",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.trace_evaluation", validation: "leanok" },
  proofs: ["prf:b1-figure-eight-row"],
  uses: ["thm:ideal-tetrahedron-volume", "thm:figure-eight-complement"],
  tags: ["figure-8-knot", "temperley-lieb", "quantum-dilogarithm", "hyperbolic-volume"],
});
