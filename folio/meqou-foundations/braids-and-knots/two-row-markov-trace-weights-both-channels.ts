import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-row-markov-trace-weights-both-channels",
  title: "The two-row Markov trace assigns nonzero weight to both the exclusion channel and the symmetric channel",
  proofs: ["prf:two-row-markov-trace-weights-both-channels"],
  uses: ["prop:two-strand-hecke-exclusion-and-symmetric-channels"],
  lean: {
    ref: "qou:QOU.EightfoldWay.MarkovTraceKeepsBothChannels.markov_trace_keeps_both_channels",
  },
  tags: ["hecke-algebra", "markov-trace", "exclusion-channel", "symmetric-channel"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C prop:markov-trace-keeps-both-channels. Proved sorry-free in MathlibContrib.QuantumAlgebra.Hecke.MarkovTraceKeepsBothChannels:177.",
    },
  ],
});
