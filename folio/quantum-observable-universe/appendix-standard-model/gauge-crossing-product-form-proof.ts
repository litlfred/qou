import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gauge-crossing-product-form",
  of: "prop:gauge-crossing-product-form",
  title: "Proof of on three quark strands a gauge crossing that satisfies the braid relation is a product of a flavour crossing and a colour crossing",
  lean: { ref: "qou:QOU.StandardModel.RankTwoColourJunction.ProductForm.TwoHecke.product_form" },
  uses: ["prop:gauge-crossing-product-form"],
});
