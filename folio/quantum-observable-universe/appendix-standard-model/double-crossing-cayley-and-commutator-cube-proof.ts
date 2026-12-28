import { proof } from "../../schema/builders";

export default proof({
  label: "prf:double-crossing-cayley-and-commutator-cube",
  of: "prop:double-crossing-cayley-and-commutator-cube",
  title: "Proof of the double crossing is a Cayley transform with parameter h over the quantum two, the commutator of adjacent crossings cubes to minus the quantum three times itself, and no ordered quotient has a square root of minus one",
  lean: { ref: "qou:QOU.StandardModel.WeakComparisonGap.doubleCrossing_cayley" },
  uses: ["prop:double-crossing-cayley-and-commutator-cube"],
});
