import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-swap-split-bundle-ratio",
  renamedFrom: ["prop:strand-order-coupling-ratio"],
  title: "Braid-relation scalar uniqueness and split $(3, 2)$ pair-exchange ratios",
  lean: { ref: "qou:QOU.StandardModel.StrandOrderMixingAngle.strand_order_coupling_ratio", validation: "not_checked" },
  uses: [],
  tags: ["algebra", "braid-relation", "split-strand-bundle", "balanced-levi-grading", "commutative-ring"],
});
