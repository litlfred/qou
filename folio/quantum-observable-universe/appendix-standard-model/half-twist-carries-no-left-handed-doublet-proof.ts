import { proof } from "../../schema/builders";

export default proof({
  label: "prf:half-twist-carries-no-left-handed-doublet",
  of: "prop:half-twist-carries-no-left-handed-doublet",
  title: "Proof of labellings of a half twist constant on the closure components have at most one odd label count, so no half twist carries a left-handed quark or lepton doublet",
  lean: { ref: "qou:QOU.StandardModel.HalfTwistWeakDoubletNoGo.count_modEq_fixed" },
  uses: ["prop:half-twist-carries-no-left-handed-doublet"],
});
