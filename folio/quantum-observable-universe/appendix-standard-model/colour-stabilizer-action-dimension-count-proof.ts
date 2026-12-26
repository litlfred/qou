import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-stabilizer-action-dimension-count",
  of: "prop:colour-stabilizer-action-dimension-count",
  title: "Proof of the colour stabiliser action class is a dimension count, and the tower's real colour triplet has no complex structure",
  lean: { ref: "qou:QOU.StandardModel.not_colourStabilizerAction_of_dim_sq_lt" },
  uses: ["prop:colour-stabilizer-action-dimension-count"],
});
