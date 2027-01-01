import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-loop-product-inverse-square",
  of: "prop:markov-loop-product-inverse-square",
  title: "Proof that the product of the two Markov loop values is $1/[2]_q^2$",
  lean: { ref: "qou:QOU.MassTheory.ChainTraceFactor.markov_loop_product_inverse_square" },
  uses: [
    "prop:markov-loop-product-inverse-square",
    "meqou-foundations:def:bar-involution",
    "prop:toroidal-harmonics-delta-lambda"
  ],
  tags: [
    "markov-trace",
    "bar-involution"
  ],
});
