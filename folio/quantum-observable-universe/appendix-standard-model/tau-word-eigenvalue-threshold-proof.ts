import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tau-word-eigenvalue-threshold",
  of: "prop:tau-word-eigenvalue-threshold",
  title: "Proof of in the two-dimensional Hecke block, minus q to the fifth is an eigenvalue of the tau word exactly on an explicit palindromic locus",
  lean: { ref: "qou:QOU.StandardModel.TauPositivityThreshold.threshold_palindromic" },
  uses: ["prop:tau-word-eigenvalue-threshold"],
});
