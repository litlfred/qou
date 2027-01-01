import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tetrahedral-generation-rays-scope",
  title: "Three generation vectors from the four-sheet tetrahedron, and what they leave open",
  lean: { ref: "qou:QOU.EightfoldWay.BringThreeGenAndPmnsOverlapBridge.lowdin_three_gen_basis_orthonormal_cleared36" },
  uses: ["meqou-foundations:prop:s3-commutant-trace-free-degeneracy", "meqou-geometry-and-mass:prop:tm1-cleared-rank-one-projectors"],
  tags: ["standard-model", "generations", "brings-surface", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Parts I, II (cross-sheet) and IV of BringThreeGenAndPmnsOverlapBridge. Sorry-free; CommRing." },
  ],
});
