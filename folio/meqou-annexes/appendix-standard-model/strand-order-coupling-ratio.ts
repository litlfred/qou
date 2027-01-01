import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strand-order-coupling-ratio",
  title: "One factor for swapping like strands fixes the ratio of the couplings",
  lean: { ref: "qou:QOU.StandardModel.StrandOrderMixingAngle.strand_order_coupling_ratio", validation: "not_checked" },
  uses: ["meqou-foundations:prop:braid-swap-split-bundle-ratio", "prop:joint-volume-form-charges", "prop:weak-mixing-bidoublet"],
  tags: ["electroweak", "weinberg-angle", "hypercharge", "braid-group"],
});
