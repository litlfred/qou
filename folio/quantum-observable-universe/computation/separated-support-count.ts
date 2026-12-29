import { proposition } from "../../schema/builders";

/**
 * Separated supports: the exact number of basis words after one inductive
 * step of a block-by-block assembly (bean qou-tn6f).
 */
export default proposition({
  label: "prop:separated-support-count",
  title: "Separated supports: the exact count of words after one inductive step",
  proofs: ["prf:separated-support-count"],
  lean: { ref: "qou:QOU.Interactions.SeparatedSupportCount.card_support_eq" },
  uses: ["prop:nuclear-groebner-reduction"],
  cites: ["iwahori1964", "matsumoto1964"],
  tags: ["groebner-shirshov", "hecke-algebra", "normal-form", "inductive"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card 2026-12-27 21:40:23Z (cmsg_01H9cBvdoT3vcjHkS7QAyTqgGpyuF1SXw34WE5Qs7Sp5k4), option \"Open it, merge when checks pass\" on \"Add the exact word count for separated nucleon supports to the paper?\". Bean qou-tn6f. Lean: QOU/Confinement/SeparatedSupportCount.lean, over a commutative ring; the only input is the structure HeckeBasis (central scalars, T 1 = 1, T_x T_y = T_{xy} when inversion counts add, linear independence), with groupAlgebra the q = 1 instance; axioms propext, Classical.choice, Quot.sound." },
  ],
});
