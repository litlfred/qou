import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bond-sum-trace-isospin",
  of: "prop:bond-sum-trace-isospin",
  title: "Proof: The trace of a sum of crossings over a set of bonds",
  uses: ["prop:bond-sum-trace-isospin"],
  lean: { ref: "qou:QOU.BraidKnot.FrobeniusCharacterRatio.bond_sum_every_item" },
});
