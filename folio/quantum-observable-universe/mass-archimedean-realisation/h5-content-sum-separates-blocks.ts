import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:h5-content-sum-separates-blocks",
  title: "The content sum of a partition of five separates and orders the seven blocks of the Hecke algebra on five strands",
  lean: { ref: "qou:QOU.StandardModel.F15F16QuarkYukawaHierarchyAndH5PartitionBridge.h5_all_seven_partitions_strict_total_order" },
  uses: ["prop:jucys-murphy-central-elements-qou"],
  tags: ["hecke-algebra", "jucys-murphy", "partitions", "dominance-order"],
  proofs: ["prf:h5-content-sum-separates-blocks"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers F15F16QuarkYukawaHierarchyAndH5PartitionBridge (only its partition statements; the Yukawa readings in the module are not part of this block). Commutative ring with q q^-1 = 1; strictly ordered commutative ring with q > 1 for part 3. Sorry-free, no measured value." },
  ],
});
