import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-moves-trace-identities",
  title: "Proof that Markov moves are trace identities",
  uses: ["thm:markov-moves-trace-identities", "thm:categorical-trace-properties", "prop:vacuum-monoid"],
});
