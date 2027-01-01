import { proof } from "../../schema/builders";

export default proof({
  label: "prf:excitation-words-do-not-give-inverse-square",
  of: "prop:excitation-words-do-not-give-inverse-square",
  title: "Proof: Stabilised Hopf words grow linearly, not as an inverse square",
  uses: ["prop:excitation-words-do-not-give-inverse-square"],
  lean: { ref: "qou:QOU.EightfoldWay.GaugeTruncationNoFreeParamAndExcitationGsWords.hopf_stabilised_strictly_reduced_vs_sameStrand_nonreduced" },
});
