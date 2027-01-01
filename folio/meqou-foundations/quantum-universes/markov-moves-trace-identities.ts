import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:markov-moves-trace-identities",
  title: "Markov moves are identities of the categorical trace",
  tags: ["category-theory", "braid", "markov", "trace", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0BraidClosureMarkov.markov_moves_trace_identities",
    validation: "not_checked",
  },
  uses: ["def:braid-closure", "thm:categorical-trace-properties", "prop:vacuum-monoid"],
  proofs: ["prf:markov-moves-trace-identities"],
  cites: ["markov1936", "kassel1995", "turaev1994"],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Pre-transcription companion of the Markov-trace blocks of Volume II. The comparison of a categorical closure with a Hecke Markov-trace family is the existing `QOU.MathlibExt.braided_closure_eq_markov` (BraidKnotOctonion/BraidedClosure.lean), which needs a Hecke braiding and is post-transcription; this theorem needs neither." },
  ],
});
