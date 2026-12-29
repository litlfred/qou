import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:markov-trace-ring-level",
  title: "The Markov trace on the Hecke tower over an aether algebra",
  tags: ["hecke-algebra", "markov-trace", "ring-level", "pre-transcription"],
  cites: ["jones1987", "jimbo1986", "turaev1988"],
  lean: {
    ref: "qou:HeckeTemperleyLieb.MarkovTraceRingLevel.markov_trace_ring_level",
    validation: "leanok",
  },
  uses: ["def:aether-parameter", "def:braid-group"],
  proofs: ["prf:markov-trace-ring-level"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-10",
      body:
        "Owner card 2026-12-10 \"Split Jones–Markov (Recommended)\": ring-level general-n half of thm:jones-markov-trace. Lean HeckeTemperleyLieb/MarkovTraceRingLevel.lean (markov_trace_ring_level, d = 2 instance of HeckeTemperleyLieb/GeneralNOcneanuMarkovTraceTower normalizedOcneanuTrace_axioms); closes agreement gap D for existence. Axioms propext, Quot.sound, Classical.choice (upstream Mathlib matrix/quotient).",
    },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"Uniqueness, the weights on irreducible modules and the Schur–Weyl vanishing over $\\mathbb{C}$ are [the transcribed Jones–Markov theorem](#thm:jones-markov-trace).\" (forward link; thm:jones-markov-trace already links back to this theorem.)" },
  ],
});
