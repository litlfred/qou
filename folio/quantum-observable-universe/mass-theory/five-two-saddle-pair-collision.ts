import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-two-saddle-pair-collision",
  title: "The collision of the complex pair of deformed $5_2$ saddles, in closed form",
  tags: ["five-two", "cubic", "discriminant", "collision", "deformed-saddle"],
  lean: {
    ref: "qou:QOU.QBeta.FiveTwoDeformedSaddle.collision_eq_arccos",
    validation: "leanok",
  },
  uses: ["prop:five-two-unit-circle-root-structure"],
});
