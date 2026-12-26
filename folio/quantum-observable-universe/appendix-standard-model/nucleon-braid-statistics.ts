import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nucleon-braid-statistics",
  title: "In the spin-isospin doublet block, only opposite braiding with a fixed state and equal braiding with a sign-changing state have solutions",
  lean: { ref: "qou:QOU.StandardModel.NucleonBraidStatistics.same_sign_unique" },
  uses: ["def:labelled-mass-trace"],
  tags: ["nucleon", "braid-statistics", "spin", "isospin"],
  proofs: ["prf:nucleon-braid-statistics"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers NucleonBraidStatistics; the fixed-state uniqueness is NucleonCovariantAxial.mirror_fixed_unique. Commutative ring with q and [2] = q + q^-1 units (and 2, q - q^-1 units for part 1). The coupling readings in the module (axial and moment ratios) are not part of this block. Sorry-free, no measured value." },
  ],
});
