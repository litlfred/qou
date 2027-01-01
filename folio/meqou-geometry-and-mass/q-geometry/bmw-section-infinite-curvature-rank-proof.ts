import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bmw-section-infinite-curvature-rank",
  renamedFrom: ["prf:curvature-rank-no-gb-stratification"],
  of: "prop:bmw-section-infinite-curvature-rank",
  title: "Proof that standard basis words have infinite curvature rank",
  uses: ["prop:bmw-section-infinite-curvature-rank", "meqou-foundations:def:curvature-rank"],
  lean: { ref: "qou:QOU.HeckeTL.CupCapDepth.curvatureRank_section_ne" },
});
