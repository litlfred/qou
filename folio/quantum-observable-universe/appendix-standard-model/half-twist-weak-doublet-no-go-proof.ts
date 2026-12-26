import { proof } from "../../schema/builders";

export default proof({
  label: "prf:half-twist-weak-doublet-no-go",
  of: "prop:half-twist-weak-doublet-no-go",
  title: "Proof of a half twist cannot carry a left-handed weak doublet",
  lean: { ref: "qou:QOU.StandardModel.HalfTwistWeakDoubletNoGo.at_most_one_odd" },
  uses: ["prop:half-twist-weak-doublet-no-go"],
});
