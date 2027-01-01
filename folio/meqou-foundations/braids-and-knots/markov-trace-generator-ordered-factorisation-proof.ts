import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-generator-ordered-factorisation",
  title: "Proof of thm:markov-trace-generator-ordered-factorisation",
  proves: "thm:markov-trace-generator-ordered-factorisation",
  uses: ["thm:markov-trace-generator-ordered-factorisation"],
  tags: ["markov-trace", "factorisation", "hecke-algebra", "chain-word"],
});
