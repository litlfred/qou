import { proof } from "../../schema/builders";

export default proof({
  label: "prf:seifert-gram-jacobian",
  of: "prop:seifert-gram-jacobian",
  title: "Proof of the Gram determinant ratio",
  uses: ["prop:seifert-gram-jacobian"],
  lean: { ref: "qou:QOU.Observations.SeifertGramRatio.seifert_gram_jacobian" },
});
