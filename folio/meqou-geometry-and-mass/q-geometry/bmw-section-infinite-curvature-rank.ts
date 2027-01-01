import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bmw-section-infinite-curvature-rank",
  title: "Linear sections from $H_n(R, q)$ into $\\mathrm{BMW}_n(R)$ have infinite curvature rank",
  lean: {
    ref: "qou:QOU.HeckeTL.CupCapDepth.curvatureRank_section_ne",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:def:curvature-rank",
    "meqou-foundations:def:hecke-curvature-2-cocycle",
  ],
  proofs: ["prf:bmw-section-infinite-curvature-rank"],
  cites: ["wenzl1990"],
  tags: ["curvature-rank", "bmw-algebra", "hecke-algebra", "ring-first"],
});
