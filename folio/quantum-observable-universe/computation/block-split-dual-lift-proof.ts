import { proof } from "../../schema/builders";

export default proof({
  label: "prf:block-split-dual-lift",
  title: "Proof of the dual lift",
  of: "prop:block-split-dual-lift",
  uses: ["prop:block-split-dual-lift"],
  lean: { ref: "qou:QOU.BraidKnot.dual_lift_le_optimum" },
});
