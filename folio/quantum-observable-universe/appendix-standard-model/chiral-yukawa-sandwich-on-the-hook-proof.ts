import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chiral-yukawa-sandwich-on-the-hook",
  of: "prop:chiral-yukawa-sandwich-on-the-hook",
  title: "Proof of on the two-dimensional block of the three-strand Hecke algebra the chirality sandwich of an even power of a crossing is a single bar-odd q-integer entry",
  lean: { ref: "qou:QOU.StandardModel.YukawaGenerationSplittingBridge.gj_clebsch_bar_defect_eq_f15_yukawa" },
  uses: ["prop:chiral-yukawa-sandwich-on-the-hook"],
});
