import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-weak-counit",
  title: "When the Markov trace is the counit of a weak bialgebra",
  tags: ["markov-trace", "hecke-algebra", "frobenius", "weak-hopf-algebra", "ring-level", "pre-transcription"],
  cites: ["bohm-nill-szlachanyi1999-weak-hopf"],
  lean: {
    ref: "qou:BraidKnotOctonion.QuantumTraceWeakCounit.exists_isWeakBialgebra_iff_quantumDim",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:thm:markov-trace-ring-level", "thm:mass-of-a-closed-braid"],
  proofs: ["prf:markov-trace-weak-counit"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Bean qou-mlun. Lean: `MathlibExt/WeakBialgebraCounit.lean`, `HeckeTemperleyLieb/MarkovQuotientWeakCounit.lean` and `BraidKnotOctonion/QuantumTraceWeakCounit.lean`, over any commutative ring and for every Markov trace. It extends item 2 of prop:categorical-mass-markov, which excludes a multiplicative counit over a field of characteristic zero." },
  ],
});
