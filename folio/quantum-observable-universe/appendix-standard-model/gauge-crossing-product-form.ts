import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gauge-crossing-product-form",
  title: "On three quark strands a gauge crossing that satisfies the braid relation is a product of a flavour crossing and a colour crossing",
  lean: { ref: "qou:QOU.StandardModel.RankTwoProductFormModel.product_form_model" },
  uses: ["prop:sm-colour-product-crossing-not-hecke"],
  tags: ["quark-strand", "braid-relation", "hecke-algebra", "product-crossing", "colour", "flavour"],
  proofs: ["prf:gauge-crossing-product-form"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers RankTwoProductFormModel. The abstract statement, under a faithfulness hypothesis, is RankTwoProductForm (proof block). Domain of coefficients. . Sorry-free, no measured value." },
  ],
});
