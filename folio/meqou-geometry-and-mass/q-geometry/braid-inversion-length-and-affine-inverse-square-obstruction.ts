import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-inversion-length-and-affine-inverse-square-obstruction",
  renamedFrom: ["prop:excitation-words-do-not-give-inverse-square"],
  title: "Inversion counts of braid-word ladders and non-existence of affine inverse-square laws",
  lean: {
    ref: "qou:QOU.EightfoldWay.GaugeTruncationNoFreeParamAndExcitationGsWords.affine_sequence_cannot_match_balmer_inv_sq"
  },
  uses: [],
  proofs: ["prf:braid-inversion-length-and-affine-inverse-square-obstruction"],
  cites: ["humphreys1990"],
  tags: ["braid-words", "inversions", "ordered-ring", "obstruction"],
});
