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
    ref: "qou:QOU.HeckeTemperleyLieb.ProductCrossing.prod_crossing_cubic",
  },
  tags: ["appendix", "standard-model", "color", "hecke"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Proved, sorry-free (`lean/HeckeTemperleyLieb/ProductCrossingCubic.lean`). Backup test T9 on " +
        "bean qou-z4wf for the card option '1: Product sl2 x gl3', run after the chosen option 3. " +
        "It shows the product option puts the colour-flavour crossing outside the one Hecke tower; " +
        "it does not rule out a product category with extra coupling data.",
    },
  ],
});
