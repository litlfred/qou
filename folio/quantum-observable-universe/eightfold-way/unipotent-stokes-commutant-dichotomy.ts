import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:unipotent-stokes-commutant-dichotomy",
  title:
    "Unimodularity of the Borromean-step and figure-eight companions and the unipotent Stokes commutant dichotomy",
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.gluon_and_fig8_companion3_unimodular_and_stokes_dichotomy",
    validation: "not_checked",
  },
  uses: ["prop:palindromic-companion-slope-realizations"],
  cites: ["ramis-sauloy-zhang2013"],
  proofs: ["prf:unipotent-stokes-commutant-dichotomy"],
  tags: ["eightfold-way", "q-difference", "stokes-phenomenon", "ordered-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Split from the bundle thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes, one result per independent Lean lemma (RT-3 rank 3, owner card 2026-12-29; bean qou-da6d)." },
  ],
});
