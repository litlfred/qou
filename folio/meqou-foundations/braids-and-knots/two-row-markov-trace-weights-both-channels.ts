import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-row-markov-trace-weights-both-channels",
  renamedFrom: ["prop:markov-trace-keeps-both-channels"],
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
      date: "2026-12-28",
      body: "lean.ref names one theorem that states every item of the block: QOU.EightfoldWay.MarkovTraceKeepsBothChannels.markov_trace_keeps_both_channels. Axioms propext, Classical.choice, Quot.sound at most.",
    },
    {
      kind: "status",
      date: "2026-11-27",
      body: "Sorry-free (`MarkovTraceKeepsBothChannels.lean`). Negative scope result: the Markov trace at `z_2 = q^3 / (q^2 + 1)` weights both channels non-trivially and does not select between them.",
    },
  ],
});
