import { proof } from "../../schema/builders";

export default proof({
  label: "prf:curvature-rank-no-gb-stratification",
  title: "Proof that standard basis words have infinite curvature rank",
  uses: ["prop:curvature-rank-no-gb-stratification", "meqou-foundations:def:curvature-rank"],
  lean: { ref: "qou:QOU.HeckeTL.CupCapDepth.curvatureRank_section_ne" },
});
