import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-moves-trace-identities",
  title: "Proof that Markov moves are trace identities",
  lean: { ref: "qou:QOU.PreTranscription.T0BraidClosureMarkov.markov_moves_every_item" },
  uses: ["thm:markov-moves-trace-identities", "thm:categorical-trace-properties", "prop:vacuum-monoid"],
});
