import { proof } from "../../schema/builders";

export default proof({
  label: "prf:one-cup-magnetic-coefficient-sign",
  of: "prop:one-cup-magnetic-coefficient-sign",
  title: "Proof of the one-cup magnetic coefficient is minus d times the cup trace ratio, and it is never positive when pair projections are weighted non-negatively",
  lean: { ref: "qou:QOU.StandardModel.MagneticCupTraceWeight.cup_sum_eq_neg_d" },
  uses: ["prop:one-cup-magnetic-coefficient-sign"],
});
