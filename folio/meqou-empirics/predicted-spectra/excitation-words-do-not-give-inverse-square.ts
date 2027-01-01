import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:excitation-words-do-not-give-inverse-square",
  title: "Stabilised Hopf words grow linearly, not as an inverse square",
  lean: { ref: "qou:QOU.EightfoldWay.GaugeTruncationNoFreeParamAndExcitationGsWords.affine_sequence_cannot_match_balmer_inv_sq" },
  proofs: ["prf:excitation-words-do-not-give-inverse-square"],
  uses: ["meqou-geometry-and-mass:prop:braid-inversion-length-and-affine-inverse-square-obstruction", "prop:bohr-model-from-scale-balance"],
  cites: ["humphreys1990"],
  tags: ["atomic-spectra", "braid-words", "no-go", "hydrogen"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 3 of GaugeTruncationNoFreeParamAndExcitationGsWords (qou-xc7g). Items 1 and 2 are hopf_stabilised_strictly_reduced_vs_sameStrand_nonreduced; item 3 is the lean.ref. For item 2 the Lean theorem evaluates the inversion count on sigma_0^3 only; the general case is in the narrative proof. Sorry-free." },
  ],
});
