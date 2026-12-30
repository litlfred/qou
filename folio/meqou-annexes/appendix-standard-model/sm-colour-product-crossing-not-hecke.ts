import { proposition } from "../../schema/builders";

/**
 * The product of two commuting Hecke crossings (one on the flavour factor, one on the colour
 * factor) satisfies a cubic relation and, in general, no quadratic one, so it is not a Hecke
 * generator.
 */
export default proposition({
  label: "prop:sm-colour-product-crossing-not-hecke",
  title: "A product of two Hecke crossings is cubic, not Hecke",
  uses: ["prop:sm-colour-homfly-level-three"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.ProductCrossing.product_crossing_every_item",
  },
  tags: ["appendix", "standard-model", "color", "hecke"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.HeckeTemperleyLieb.ProductCrossing.product_crossing_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21252." },
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Proved, sorry-free (`lean/HeckeTemperleyLieb/ProductCrossingCubic.lean`). Backup test T9 on " +
        "bean qou-z4wf for the card option '1: Product sl2 x gl3', run after the chosen option 3. " +
        "It shows the product option puts the colour-flavour crossing outside the one Hecke tower; " +
        "it does not rule out a product category with extra coupling data.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean proof writes those coefficients down and checks the identity by ring arithmetic.» | «**Formal statements.** `prod_crossing_cubic`, `no_monic_quadratic_of_three_values`, `modelA_hecke`, `modelB_hecke`, `product_not_monic_quadratic` and `product_not_hecke`, in `lean/HeckeTemperleyLieb/ProductCrossingCubic.lean`, namespace `QOU.HeckeTemperleyLieb.ProductCrossing`. The Lean writes `qi` for $q^{-1}$.»" },
  ],
});
