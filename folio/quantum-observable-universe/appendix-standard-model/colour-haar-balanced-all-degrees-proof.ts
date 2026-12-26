import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-haar-balanced-all-degrees",
  of: "prop:colour-haar-balanced-all-degrees",
  title: "Proof of the balanced trace weight is unchanged by adding a column in every degree, while the raw weight is not",
  lean: { ref: "qou:QOU.StandardModel.ColourHaarBalancedAllDegrees.weylNum_column" },
  uses: ["prop:colour-haar-balanced-all-degrees"],
});
