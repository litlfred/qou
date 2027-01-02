import { remark } from "../../schema/builders";

/**
 * The Markov trace under the maps of the confinement category: unchanged by
 * idle strands, changed in general by folding and unfolding, and multiplied
 * under dressing when binding word and core share at most one strand.
 */
export default remark({
  label: "rem:confinement-category-markov-functor",
  title: "The Markov trace under folding, unfolding and dressing",
  interprets: "def:confinement-category",
  uses: ["def:confinement-category", "def:confined-particle", "meqou-foundations:rem:markov-trace-inductive-limit"],
  tags: [
    "markov-trace",
    "confinement",
    "category",
  ],
});
