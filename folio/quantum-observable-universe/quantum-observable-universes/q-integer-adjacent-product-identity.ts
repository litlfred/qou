import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-integer-adjacent-product-identity",
  title: "For balanced quantum integers, the product of two adjacent ones exceeds every other split of the same total by an explicit product",
  lean: { ref: "qou:QOU.StandardModel.F7AlphaBringSelbergNormalizationBridge.f7_schur_cassini_sum19_global_maximality" },
  uses: ["prop:q-integers-over-vacuum-ring"],
  tags: ["q-integers", "vajda-identity", "cassini"],
  proofs: ["prf:q-integer-adjacent-product-identity"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers F7AlphaBringSelbergNormalizationBridge (only its q-integer identity; the fine-structure readings in the module are not part of this block). Strictly ordered commutative ring with q q^-1 = 1 and q > 1. Sorry-free, no measured value." },
  ],
});
