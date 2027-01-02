import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:braid-closure-quantum-trace",
  title: "The closure of a braid is its quantum trace",
  tags: ["braid", "hecke-algebra", "markov-trace", "quantum-trace", "ring-level", "pre-transcription"],
  cites: ["jimbo1986", "turaev1988"],
  lean: {
    ref: "qou:BraidKnotOctonion.BraidClosureQuantumTrace.braid_closure_is_quantum_trace",
    validation: "not_checked",
  },
  uses: ["def:braid-group", "thm:markov-trace-ring-level"],
  proofs: ["prf:braid-closure-quantum-trace"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Bean qou-bcqt. Lean: `BraidClosureQuantumTrace.braid_closure_is_quantum_trace` states all three items over an arbitrary commutative ring, for every d ≥ 1. The state sum is `PLDiagram.value` of `PLDiagram.braidClosure` for the model `glModel d q`; the action is `JimboGLEnd.jimboE`. Lean counts generators, so its `m` is one less than the number n of strands, and its labels start at 0." },
  ],
});
