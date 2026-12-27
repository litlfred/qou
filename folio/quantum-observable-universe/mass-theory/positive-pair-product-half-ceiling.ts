import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:positive-pair-product-half-ceiling",
  title: "A product of positive factors has second-order coefficient below one half",
  lean: { ref: "qou:QOU.FlavorDressing.pairSum_lt_half_sq" },
  proofs: ["prf:positive-pair-product-half-ceiling"],
  uses: ["ident:flavor-split-aether-mass"],
  tags: ["flavor-split", "elementary-symmetric", "mass-splitting", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 9). Covers PairProductCoefficientBound (namespace QOU.FlavorDressing; works over List ℝ). The value 0.929254 of the docstring is a fit to measured masses and is used only in the reading. Sorry-free." },
  ],
});
