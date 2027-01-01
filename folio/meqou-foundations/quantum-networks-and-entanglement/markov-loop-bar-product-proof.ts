import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-loop-bar-product",
  renamedFrom: ["prf:markov-loop-product-inverse-square"],
  of: "prop:markov-loop-bar-product",
  title: "Proof that the product of the two Markov loop values is $1/[2]_q^2$",
  uses: ["prop:markov-loop-bar-product", "def:bar-involution"],
  lean: { ref: "qou:QOU.MassTheory.ChainTraceFactor.markov_loop_product_inverse_square" },
});
