import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weinberg-period-candidates",
  of: "prop:weinberg-period-candidates",
  title: "Proof of the genus, fibre-dressed and quantum-genus Weinberg periods differ only at order h², by an exact one-loop shift",
  lean: { ref: "qou:QOU.StandardModel.WeinbergPeriodFamilyReduction.q4_eq_s_mul" },
  uses: ["prop:weinberg-period-candidates"],
});
