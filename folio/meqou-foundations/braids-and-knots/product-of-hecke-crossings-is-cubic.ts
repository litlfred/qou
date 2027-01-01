import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:product-of-hecke-crossings-is-cubic",
  renamedFrom: ["prop:sm-colour-product-crossing-not-hecke"],
  title: "A product of two commuting Hecke crossings obeys a minimal cubic relation, not a Hecke relation",
  proofs: ["prf:product-of-hecke-crossings-is-cubic"],
  uses: ["prop:ocneanu-trace-level-three-row-cap"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.ProductCrossing.prod_crossing_cubic",
  },
  tags: ["hecke-algebra", "product-crossing", "cubic-relation"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body: "Sorry-free (`HeckeTemperleyLieb/ProductCrossingCubic.lean`: `prod_crossing_cubic`, `no_monic_quadratic_of_three_values`, `product_not_monic_quadratic`, `product_not_hecke`). Shows a tensor-product crossing lies outside a single quadratic Hecke tower without excluding a product category or product trace.",
    },
  ],
});
