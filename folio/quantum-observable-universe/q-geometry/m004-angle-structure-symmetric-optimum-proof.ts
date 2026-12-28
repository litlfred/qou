import { proof } from "../../schema/builders";

export default proof({
  label: "prf:m004-angle-structure-symmetric-optimum",
  title: "Proof: the figure-eight angle-structure polytope, its fixed line and the regular point",
  lean: { ref: "qou:QOU.Knot.M004AngleStructure.symmetric_optimum_every_item" },
  uses: ["prop:m004-angle-structure-symmetric-optimum"],
});
