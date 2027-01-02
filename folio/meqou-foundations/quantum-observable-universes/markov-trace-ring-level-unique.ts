import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:markov-trace-ring-level-unique",
  title: "Uniqueness of the Markov trace on the Hecke tower over a commutative ring",
  tags: ["hecke-algebra", "markov-trace", "uniqueness", "ring-level", "pre-transcription"],
  cites: ["jones1987", "kassel2008"],
  lean: {
    ref: "qou:HeckeTemperleyLieb.MarkovTraceUniqueness.markov_trace_ring_level_uniqueness",
    validation: "leanok",
  },
  uses: ["thm:markov-trace-ring-level", "def:braid-group"],
  proofs: ["prf:markov-trace-ring-level-unique"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Dirac follow-up (c) of handover bean qou-h0v1: general-n uniqueness of the Markov trace, until now cited (Jones 1987). Lean HeckeTemperleyLieb/MarkovTraceUniqueness.lean: span_eq_top (H_{n+1} = ι H_n + ι H_n σ_n ι H_n, from the presentation, no basis), markov_trace_unique (any z), markov_trace_ring_level_unique (z = q³(1+q²)⁻¹, with markov_trace_ring_level). Axioms propext, Quot.sound, Classical.choice.",
    },
  ],
});
