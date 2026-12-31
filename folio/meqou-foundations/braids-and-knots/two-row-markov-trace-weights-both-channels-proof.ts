import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-row-markov-trace-weights-both-channels",
  of: "prop:two-row-markov-trace-weights-both-channels",
  title: "Proof that the two-row Markov trace assigns nonzero weight to both two-strand channels",
  uses: ["prop:two-row-markov-trace-weights-both-channels"],
});
