import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s5-twisted-bilinear-form-lengths",
  renamedFrom: ["prop:weak-charge-lengths"],
  title: "$S_5$-invariant bilinear forms on zero-sum vectors and split $(3, 2)$ norm ratios",
  lean: { ref: "qou:QOU.StandardModel.BringAreaWeakAngle.weak_charge_lengths", validation: "not_checked" },
  uses: [],
  tags: ["algebra", "symmetric-group", "bilinear-form", "split-strand-bundle", "balanced-levi-grading", "commutative-ring"],
});
