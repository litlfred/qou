import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-inversion-length-and-affine-inverse-square-obstruction",
  title: "Proof of prop:braid-inversion-length-and-affine-inverse-square-obstruction",
  proves: "prop:braid-inversion-length-and-affine-inverse-square-obstruction",
  tags: ["braid-words", "inversions", "ordered-ring", "obstruction"],
  lean: { ref: "qou:QOU.EightfoldWay.GaugeTruncationNoFreeParamAndExcitationGsWords.hopf_stabilised_strictly_reduced_vs_sameStrand_nonreduced" },
  uses: ["prop:braid-inversion-length-and-affine-inverse-square-obstruction"],
});
