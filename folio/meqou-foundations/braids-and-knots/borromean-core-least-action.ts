import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:borromean-core-least-action",
  title: "The Borromean word has least action among pure zero-linking three-braids",
  lean: { ref: "qou:QOU.BraidsAndKnots.BorromeanCoreLeastAction.borromean_core_least_action" },
  uses: [
    "def:dequantised-action",
    "meqou-standard-model:thm:photon-vertex-least-action",
    "thm:borromean-word-minimal",
    "thm:borromean-character-fibre",
  ],
  proofs: ["prf:borromean-core-least-action"],
  tags: ["borromean", "least-action", "markov-trace", "burau", "braid-word", "lean-proved"],
});
