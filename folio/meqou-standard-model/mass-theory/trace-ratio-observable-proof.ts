import { proof } from "../../schema/builders";

export default proof({
  label: "prf:trace-ratio-observable",
  title: "Proof of the cancellation in the ratio of parent and daughter Markov traces",
  uses: ["prop:trace-ratio-observable", "meqou-foundations:thm:markov-trace-generator-ordered-factorisation"],
});
