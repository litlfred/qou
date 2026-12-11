import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-mass-markov-framing-invariance",
  title: "Proof that the framing-corrected Markov trace is invariant under the Markov moves",
  uses: [
    "prop:categorical-mass-markov-framing-invariance",
    "prop:categorical-mass-markov",
    "thm:jones-markov-trace",
  ],
});
