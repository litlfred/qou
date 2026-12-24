import { proof } from "../../schema/builders";

export default proof({
  label: "prf:trace-ratio-observable",
  title: "Proof of the cancellation in the ratio of parent and daughter Markov traces",
  uses: ["prop:trace-ratio-observable", "thm:markov-trace-factorization"],
});
