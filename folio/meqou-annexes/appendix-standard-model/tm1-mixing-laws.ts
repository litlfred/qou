import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tm1-mixing-laws",
  title: "Mixing laws when the first tribimaximal column is kept",
  lean: { ref: "qou:QOU.EightfoldWay.BringThreeGenAndPmnsOverlapBridge.tm1_reactor_atmospheric_octant_and_jarlskog_laws" },
  proofs: ["prf:tm1-mixing-laws"],
  uses: ["meqou-geometry-and-mass:prop:tm1-cleared-rank-one-projectors", "thm:bring-a4-seesaw-pmns-weinberg-lock", "ident:bring-a4-seesaw-pmns-weinberg-lock"],
  cites: ["albright-rodejohann2009", "jarlskog1985"],
  tags: ["standard-model", "neutrinos", "pmns", "trimaximal", "cp-violation"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Part III of BringThreeGenAndPmnsOverlapBridge. Item 1 is tm1_projectors_complete_hermitian_idempotent_orthogonal; items 2 to 4 are the lean.ref. The docstring states the solar law with an extra factor; the block follows the theorem statement. Sorry-free; CommRing (the comparison of the two patterns needs an ordered ring)." },
  ],
});
