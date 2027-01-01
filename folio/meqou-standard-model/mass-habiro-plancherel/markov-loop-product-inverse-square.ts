import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-loop-product-inverse-square",
  title: "The product of the two Markov loop values is $1/[2]_q^2$",
  lean: { ref: "qou:QOU.MassTheory.ChainTraceFactor.markov_loop_product_inverse_square", validation: "leanok" },
  uses: ["meqou-foundations:prop:markov-loop-bar-product", 
    "meqou-foundations:def:bar-involution"
  ],
  tags: [
    "markov-trace",
    "bar-involution",
    "toroidal-harmonics"
  ],
  proofs: [
    "prf:markov-loop-product-inverse-square"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Split from prop:toroidal-harmonics-delta-lambda under the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). Lean `markovZ_mul_mirror` states the product identity (with `markovZ_sub_heckeH` for $z_-$), standard axioms. The bar swap and the coordinate $(q^2+q^{-2})/2$ are proved in the narrative proof and are not separately formalised."
    }
  ],
});
