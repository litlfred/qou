import { proof } from "../../schema/builders";

export default proof({
  label: "prf:trace-ratio-observable",
  title: "Proof of the physical observable: ratio of Markov-traced generator volumes",
  uses: ["prop:trace-ratio-observable", "thm:markov-trace-factorization"],
});
