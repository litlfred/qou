import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-bundle-cross-symmetry-single-norm",
  renamedFrom: ["prop:one-more-strand-symmetry"],
  title: "One cross-block permutation on a $(3, 2)$ split bundle fixes a single bilinear norm and the $3/8$ split norm ratio",
  lean: {
    ref: "qou:QOU.StandardModel.OneMoreSymmetry.one_more_symmetry",
    validation: "not_checked",
  },
  uses: ["prop:split-bundle-five-unique"],
  proofs: ["prf:split-bundle-cross-symmetry-single-norm"],
  tags: ["split-bundle", "levi-grading", "bilinear-form", "brings-surface", "ring-first"],
});
