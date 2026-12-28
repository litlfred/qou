import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-weight-pair-sum-casimir",
  of: "prop:two-weight-pair-sum-casimir",
  title: "Proof: A contact force with different $(1,0)$ and $(0,1)$ strengths sums to an SU(4) Casimir and one spin–isospin term",
  uses: ["prop:two-weight-pair-sum-casimir"],
  lean: { ref: "qou:QOU.Nuclear.TwoWeightPairSum.two_weight_pair_sum_every_item" },
});
