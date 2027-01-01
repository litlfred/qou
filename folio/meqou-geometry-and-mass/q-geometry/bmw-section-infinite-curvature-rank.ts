import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bmw-section-infinite-curvature-rank",
  renamedFrom: ["prop:curvature-rank-no-gb-stratification"],
  title: "Standard basis words have infinite curvature rank",
  lean: {
    ref: "qou:QOU.HeckeTL.CupCapDepth.curvatureRank_section_ne",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:curvature-rank", "meqou-foundations:def:hecke-curvature-2-cocycle"],
  cites: ["wenzl1990"],
  proofs: ["prf:bmw-section-infinite-curvature-rank"],
  tags: ["curvature-rank", "bmw-algebra", "hecke-algebra", "gb-filtration", "ring-first"],
});
