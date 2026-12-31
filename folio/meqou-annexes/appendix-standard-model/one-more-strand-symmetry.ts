import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:one-more-strand-symmetry",
  title: "One symmetry between a colour and an isospin strand leaves one coupling",
  lean: { ref: "qou:QOU.StandardModel.OneMoreSymmetry.one_more_symmetry", validation: "not_checked" },
  uses: ["meqou-foundations:prop:split-bundle-cross-symmetry-single-norm", "prop:weak-charge-lengths"],
  tags: ["electroweak", "weinberg-angle", "unification", "brings-surface"],
});
