import { proof } from "../../schema/builders";

export default proof({
  label: "prf:added-strand-keeps-the-sector-ratio",
  of: "prop:added-strand-keeps-the-sector-ratio",
  title: "Proof: A strand added on the right keeps the ratio of the two nucleon sectors",
  uses: ["prop:added-strand-keeps-the-sector-ratio"],
  lean: { ref: "qou:QOU.QBeta.HydrogenFlavourSplit.left_ratio" },
});
