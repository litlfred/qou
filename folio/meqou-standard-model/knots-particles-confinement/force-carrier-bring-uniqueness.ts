import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:force-carrier-bring-uniqueness",
  title:
    "$(T_{2,9}, T_{3,5})$ is the unique pair of genus-$4$ torus knots",
  lean: {
    ref: "qou:QOU.Archimedean.force_carrier_bring_uniqueness_statement",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:prop:torus-knot-generators"],
  tags: [
    "force-carrier",
    "torus-knot",
    "genus-4",
    "brings-surface",
    "uniqueness",
    "number-theoretic",
  ],
});
