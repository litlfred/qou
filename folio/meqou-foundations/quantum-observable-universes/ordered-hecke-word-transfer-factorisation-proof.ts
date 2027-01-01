import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ordered-hecke-word-transfer-factorisation",
  title: "Proof of prop:ordered-hecke-word-transfer-factorisation",
  proves: "prop:ordered-hecke-word-transfer-factorisation",
  tags: ["hecke-algebra", "transfer-matrix", "markov-trace", "factorisation", "chebyshev"],
  uses: ["prop:ordered-hecke-word-transfer-factorisation", "thm:markov-trace-ring-level"],
});
