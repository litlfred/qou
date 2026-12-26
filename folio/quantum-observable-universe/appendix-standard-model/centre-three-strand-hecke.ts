import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:centre-three-strand-hecke",
  title: "An element of the three-strand Hecke algebra commutes with both generators exactly when its coefficients satisfy three linear relations",
  lean: { ref: "qou:QOU.StandardModel.N69CentralProjectionNonCircularBridge.h3_mem_center_iff" },
  uses: ["prop:hecke-three-hook-idempotent"],
  tags: ["hecke-algebra", "centre", "three-strands"],
  proofs: ["prf:centre-three-strand-hecke"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r, F-M bridge bundles mined by owner tap). Covers N69CentralProjectionNonCircularBridge (only the statement cited; the module's other readings are not part of this block). Any commutative ring and any h; the product is given by its formulas on the basis. Sorry-free, no measured value." },
  ],
});
