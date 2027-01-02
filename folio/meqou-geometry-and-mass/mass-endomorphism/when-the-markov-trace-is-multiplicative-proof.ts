import { proof } from "../../schema/builders";

export default proof({
  label: "prf:when-the-markov-trace-is-multiplicative",
  of: "prop:when-the-markov-trace-is-multiplicative",
  title: "Proof: When the Markov trace is multiplicative",
  uses: ["prop:when-the-markov-trace-is-multiplicative", "prop:markov-trace-gram-determinant"],
  lean: { ref: "qou:QOU.MathlibExt.RevisitClass.cyclicSquare_cross_term" },
});
