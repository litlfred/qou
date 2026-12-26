import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ordering-flip-needs-rank-two",
  of: "prop:ordering-flip-needs-rank-two",
  title: "Proof of an up/down mass-ordering flip between two generations forces a nonzero minor, so no rank-one flavour array produces it",
  lean: { ref: "qou:QOU.StandardModel.OrderingFlipNeedsRankTwo.minor_neg_of_flip" },
  uses: ["prop:ordering-flip-needs-rank-two"],
});
