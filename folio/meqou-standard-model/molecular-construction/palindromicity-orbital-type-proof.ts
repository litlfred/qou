import { proof } from "../../schema/builders";

export default proof({
  label: "prf:palindromicity-orbital-type",
  title: "Proof that the word-length histogram of the quotient atom is symmetric",
  uses: ["prop:palindromicity-orbital-type", "conj:shell-closure-nf-term-count"],
});
