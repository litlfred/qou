import { proof } from "../../schema/builders";

export default proof({
  label: "prf:folded-density-radius-law",
  of: "prop:folded-density-radius-law",
  title: "Proof: A core folded with one profile obeys a radius law in $A^{-2/3}$",
  uses: ["prop:folded-density-radius-law"],
  lean: { ref: "qou:QOU.Nuclear.FoldedSecondMoment.folded_density_radius_law" },
});
