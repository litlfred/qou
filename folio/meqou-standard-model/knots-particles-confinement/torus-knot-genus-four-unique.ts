import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-knot-genus-four-unique",
  title:
    "Genus-$4$ torus knots: $\\{T_{2,9}, T_{3,5}\\}$ are the only solutions",
  lean: {
    ref: "qou:QOU.Archimedean.TorusKnotGenusFour.torus_knot_genus_four_unique_iff",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:prop:torus-knot-generators", "meqou-foundations:prop:positive-braid-genus"],
  tags: [
    "torus-knot",
    "genus-4",
    "diophantine",
    "uniqueness",
    "number-theoretic",
  ],
});
