import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reversal-odd-generator-angle",
  of: "prop:reversal-odd-generator-angle",
  title: "The quantum integer three is not a square",
  lean: { ref: "qou:QOU.QBeta.EigenphaseReversalOdd.three_not_square_ratio" },
  uses: ["prop:three-strands-turn-by-every-angle"],
});
