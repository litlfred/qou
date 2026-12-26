import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-deligne-factor-intended",
  title: "Every braided crossing on two quark strands that commutes with the flavour and colour gauge generators is a product crossing",
  lean: { ref: "qou:QOU.StandardModel.RankTwoColourJunction.deligneFactor_intended" },
  uses: ["prop:gauge-crossing-product-form", "prop:sm-colour-product-crossing-not-hecke"],
  tags: ["quark-strand", "gauge-commutant", "deligne-product", "colour", "flavour"],
  proofs: ["prf:colour-deligne-factor-intended"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers RankTwoColourJunction.DeligneFactorInstance (instance of the class RankTwoColourIsDeligneFactor for the intended gauge families). The gauge-commutant step with the product-form glue is RankTwoProductFormGlue (proof block). Over a field. DeligneFactorDegenerate shows the class fails for empty gauge families (not a block). . Sorry-free, no measured value." },
  ],
});
