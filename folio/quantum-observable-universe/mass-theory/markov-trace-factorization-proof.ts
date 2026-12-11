import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-factorization",
  title: "Proof of Exact factorization of the nuclear Markov trace",
  uses: ["thm:markov-trace-factorization"],
});
