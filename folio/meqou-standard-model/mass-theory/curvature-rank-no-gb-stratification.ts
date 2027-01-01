import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:curvature-rank-no-gb-stratification",
  title: "Standard basis words have infinite curvature rank",
  lean: {
    ref: "qou:QOU.HeckeTL.CupCapDepth.curvatureRank_section_ne",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:prop:bmw-section-infinite-curvature-rank", "meqou-foundations:def:curvature-rank", "meqou-foundations:def:hecke-curvature-2-cocycle"],
  cites: ["wenzl1990"],
  proofs: ["prf:curvature-rank-no-gb-stratification"],
  tags: ["curvature-rank", "bmw-algebra", "hecke-algebra", "gb-filtration"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card 2026-12-26 23:22Z, option verbatim \"Refute it, reword the ten\" (question \"Replace the curvature-rank conjecture by its refutation?\"). Replaces conj:curvature-rank-gb-stratification, which is in fsh-guts at retired-blocks/mass-theory/2026-12-26-curvature-rank-gb-stratification with its interpretation, table and proof sketch. Lean over any commutative ring: `curvatureRank_section_ne`, `curvatureRank_section`, `curvatureRank_one_ne` in `HeckeTemperleyLieb/CupCapDepth.lean`. Bean qou-31mb." },
  ],
});
