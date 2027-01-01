import { remark } from "../../schema/builders";

export default remark({
  label: "rem:curvature-rank-mass-free-data",
  title: "What the stratified mass formula leaves free",
  interprets: "meqou-foundations:prop:orthogonal-idempotent-stratified-functional",
  lean: { ref: "qou:QOU.EightfoldWay.unit_alpha_collapses_depth_dependence" },
  uses: ["meqou-foundations:prop:orthogonal-idempotent-stratified-functional"],
  tags: ["mass", "wedderburn-decomposition", "filtration", "conjecture-status"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 11). Section 3 of CoulombAsymmetryQIntegersZeqNRhoAndCurvatureRank (qou-fq4l): ring_curvature_rank_seven_term_partition, ringCurvatureRankMass_eq_blockwiseAlphaMass, ring_chiral_nonchiral_orthogonal_split, unit_alpha_collapses_depth_dependence, curvature_rank_two_open_premises_nonvacuous_and_independent. In the last one the block data and depth functions are small samples, not computed from partitions. Sorry-free." },
  ],
});
