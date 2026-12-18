import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transfer-matrix-level-independence",
  uses: [
    "prop:transfer-matrix-level-independence",
    "lem:tmli-constituent-composite-agreement",
    "conj:vertex-is-exceptional-divisor",
    "thm:markov-trace-ring-level",
    "thm:markov-trace-product",
    "prop:markov-theorem",
    "prop:writhe-normalised-markov-invariance",
  ],
  cites: ["birman1974"],
});
