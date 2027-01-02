import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-stage-split-norm-ratio-scale-free",
  renamedFrom: ["prf:btest-weinberg-unification-scale-free"],
  of: "prop:two-stage-split-norm-ratio-scale-free",
  title: "Proof: two-stage affine elimination for the split norm ratio",
  lean: {
    ref: "qou:QOU.StandardModel.BTestWeinbergRG.btest_weinberg_package",
  },
  uses: ["prop:two-stage-split-norm-ratio-scale-free"],
});
