import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-charge-lengths",
  title: "The lengths of weak isospin and hypercharge on the five strands",
  lean: { ref: "qou:QOU.StandardModel.BringAreaWeakAngle.weak_charge_lengths", validation: "not_checked" },
  uses: ["meqou-foundations:prop:s5-twisted-bilinear-form-lengths", "prop:strand-charges-are-holomorphic-differentials"],
  tags: ["electroweak", "weinberg-angle", "hypercharge", "brings-surface"],
});
