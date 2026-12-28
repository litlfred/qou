import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weinberg-period-candidates-reduce-to-one-coefficient",
  of: "prop:weinberg-period-candidates-reduce-to-one-coefficient",
  title: "Proof of the three candidate Weinberg running periods four, the square of the quantum two and the quantum four are bar even, strictly ordered for q above one, and shift the one loop boundary by explicit amounts",
  lean: { ref: "qou:QOU.StandardModel.WeinbergPeriodFamilyReduction.gqw_shift_genus_to_fibre" },
  uses: ["prop:weinberg-period-candidates-reduce-to-one-coefficient"],
});
