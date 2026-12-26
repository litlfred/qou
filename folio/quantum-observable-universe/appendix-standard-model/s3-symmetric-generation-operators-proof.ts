import { proof } from "../../schema/builders";

export default proof({
  label: "prf:s3-symmetric-generation-operators",
  of: "prop:s3-symmetric-generation-operators",
  title: "Proof: Permutation-symmetric generation operators do not split the doublet",
  uses: ["prop:s3-symmetric-generation-operators"],
  lean: { ref: "qou:QOU.EightfoldWay.BringThreeGenAndPmnsOverlapBridge.s3_commutant_characterization" },
});
