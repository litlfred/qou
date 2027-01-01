import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s3-symmetric-generation-operators",
  title: "Permutation-symmetric generation operators do not split the doublet",
  lean: { ref: "qou:QOU.EightfoldWay.BringThreeGenAndPmnsOverlapBridge.s3_invariant_overlap_doublet_degeneracy_no_go" },
  proofs: ["prf:s3-symmetric-generation-operators"],
  uses: ["meqou-foundations:prop:s3-commutant-trace-free-degeneracy", "thm:bring-a4-seesaw-pmns-weinberg-lock"],
  tags: ["standard-model", "generations", "pmns", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Part II of BringThreeGenAndPmnsOverlapBridge. Item 1 is s3_commutant_characterization; items 2 and 3 are the lean.ref. Sorry-free; CommRing." },
  ],
});
