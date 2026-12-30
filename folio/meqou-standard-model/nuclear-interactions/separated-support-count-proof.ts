import { proof } from "../../schema/builders";

export default proof({
  label: "prf:separated-support-count",
  of: "prop:separated-support-count",
  title: "Proof of the exact count of words for separated supports",
  uses: ["prop:separated-support-count"],
  cites: [],
  lean: { ref: "qou:QOU.Interactions.SeparatedSupportCount.separated_support_every_item" },
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: QOU/Confinement/SeparatedSupportCount.lean. Lengths add: len_mul_of_preserves, len_left_swap, len_left_swap_right, len_left_right, T_mul_T_mul_T (item 1); injectivity: word_injOn, word_injOn' (item 2); counting: elt_mul_elt_mul_elt, support_subset_image, card_support_le, card_support_eq (item 3); q = 1: groupAlgebra. Ring-first; axioms propext, Classical.choice, Quot.sound." },
  ],
});
