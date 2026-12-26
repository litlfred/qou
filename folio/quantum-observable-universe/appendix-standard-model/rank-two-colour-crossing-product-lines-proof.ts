import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rank-two-colour-crossing-product-lines",
  of: "prop:rank-two-colour-crossing-product-lines",
  title: "Proof of a crossing of a flavour and a colour Hecke pair that satisfies the braid relation lies on a product of a flavour Hecke line and a colour Hecke line",
  lean: { ref: "qou:QOU.StandardModel.RankTwoColourJunction.BlockAlgebra.kblock_iff_product" },
  uses: ["prop:rank-two-colour-crossing-product-lines"],
});
