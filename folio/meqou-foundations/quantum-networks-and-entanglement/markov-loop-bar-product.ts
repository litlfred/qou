import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-loop-bar-product",
  renamedFrom: ["prop:markov-loop-product-inverse-square"],
  title: "Bar-invariant product of the two Markov loop values equals $1/[2]_q^2$",
  lean: {
    ref: "qou:QOU.MassTheory.ChainTraceFactor.markov_loop_product_inverse_square",
    validation: "leanok",
  },
  uses: ["def:bar-involution"],
  proofs: ["prf:markov-loop-bar-product"],
  tags: ["markov-trace", "bar-involution", "toroidal-harmonics"],
});
