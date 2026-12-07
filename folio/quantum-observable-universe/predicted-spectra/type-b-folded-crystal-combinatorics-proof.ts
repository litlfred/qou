import { proof } from "../../schema/builders";

export default proof({
  label: "prf:type-b-folded-crystal-combinatorics",
  title: "Proof of the Type-B folded content cancellation",
  uses: ["prop:type-b-folded-crystal-combinatorics"],
  lean: {
    ref: "qou:QOU.Archimedean.TypeBCrystal.PartitionWithCells.content_sum_plus_transpose_content_sum_eq_zero",
    validation: "not_checked",
  },
});
