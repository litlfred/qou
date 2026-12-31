import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:product-of-hecke-crossings-is-cubic",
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
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C prop:sm-colour-product-crossing-not-hecke. Proved sorry-free in MathlibContrib.QuantumAlgebra.ProductCrossingCubic (prod_crossing_cubic, product_not_monic_quadratic, product_not_hecke).",
    },
  ],
});
