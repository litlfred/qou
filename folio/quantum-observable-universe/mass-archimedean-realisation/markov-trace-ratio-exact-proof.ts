import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-ratio-exact",
  title: "Proof of Ratios of Markov traces are normalization-independent",
  uses: ["prop:markov-trace-ratio-exact"],
});
