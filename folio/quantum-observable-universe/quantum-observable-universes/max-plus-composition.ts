import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:max-plus-composition",
  title: "On positive matrices the degree turns composition into max-plus composition",
  lean: {
    ref: "qou:QOU.LeastAction.MaxPlusComposition.mul_entry_maxPlus",
    validation: "not_checked",
  },
  uses: ["lem:degree-max-plus-homomorphism", "def:dequantised-action"],
  proofs: ["prf:max-plus-composition"],
  tags: ["least-action", "tropical", "dequantisation", "enriched-category", "provable"],
});
