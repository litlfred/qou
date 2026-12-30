import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-knot-genus-four-unique",
  title:
    "Genus-$4$ torus knots: $\\{T_{2,9}, T_{3,5}\\}$ are the only solutions",
  lean: {
    ref: "qou:QOU.MathlibExt.PL.GeomBraid.torus_genus_four_every_item",
  },
  uses: ["meqou-geometry-and-mass:prop:torus-knot-generators", "meqou-foundations:prop:positive-braid-genus"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxs. Lean: QOU/BraidsAndKnots/GenBraid/TorusKnotTypes.lean states the result for knots in three-space, with the inequality of the two knots and the least number of crossings of a closed braid. QOU.Archimedean.TorusKnotGenusFour keeps the arithmetic statement alone." },
  ],
  tags: [
    "torus-knot",
    "genus-4",
    "diophantine",
    "uniqueness",
    "number-theoretic",
  ],
});
