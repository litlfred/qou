import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:palindromic-companion-slope-realizations",
  title:
    "The palindromic profile $(0, -r, -r, 0)$ is realised at $r = 1, 2, 4$ by the unknot colour-shift, Borromean-step and figure-eight companions",
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.palindromic_companion_slope_realizations_r1_r2_r4",
    validation: "not_checked",
  },
  uses: ["prop:rsz-three-slope-splitting", "meqou-foundations:rem:colour-tower-ladder", "meqou-geometry-and-mass:thm:bring-zeta5-ring-and-skew-plaquette-invariant"],
  cites: ["garoufalidis-le-2005"],
  proofs: ["prf:palindromic-companion-slope-realizations"],
  tags: ["eightfold-way", "q-difference", "coloured-jones", "newton-polygon"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Split from the bundle thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes, one result per independent Lean lemma (RT-3 rank 3, owner card 2026-12-29; bean qou-da6d)." },
  ],
});
