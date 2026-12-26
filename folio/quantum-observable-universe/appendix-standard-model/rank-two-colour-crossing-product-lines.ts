import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rank-two-colour-crossing-product-lines",
  title: "A crossing of a flavour and a colour Hecke pair that satisfies the braid relation lies on a product of a flavour Hecke line and a colour Hecke line",
  lean: { ref: "qou:QOU.StandardModel.RankTwoColourJunction.BlockAlgebra.HeckePair.product_of_braid" },
  uses: ["prop:hecke-three-higher-actions"],
  tags: ["hecke-algebra", "colour", "flavour", "braid-relation"],
  proofs: ["prf:rank-two-colour-crossing-product-lines"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers RankTwoColourJunction.BlockBraidAlgebra (namespace QOU.StandardModel.RankTwoColourJunction.BlockAlgebra). The instantiation to End(V^{⊗3} ⊗ W^{⊗3}) is not part of this module. . Integral domain, generic parameters. Sorry-free, no measured value." },
  ],
});
