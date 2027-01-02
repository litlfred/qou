import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alternating-word-degree",
  title: "The action of a three-strand word in $\\sigma_0$ and $\\sigma_1^{-1}$ counts its crossings",
  lean: {
    ref: "qou:QOU.LeastAction.AlternatingWordDegree.alternating_word_degree",
    validation: "not_checked",
  },
  uses: [
    "def:dequantised-action",
    "prop:positive-word-degree",
  ],
  proofs: ["prf:alternating-word-degree"],
  tags: ["least-action", "hecke-algebra", "markov-trace", "dequantisation"],
});
