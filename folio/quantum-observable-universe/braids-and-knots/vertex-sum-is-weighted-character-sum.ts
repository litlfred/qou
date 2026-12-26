import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vertex-sum-is-weighted-character-sum",
  title: "On three strands the vertex-model sum, the weighted character sum and the Markov trace agree",
  lean: { ref: "qou:QOU.EightfoldWay.StateSumLatticeGaugeFrobeniusAndBringWeierstrass.partition_unification_H3_sl3_twentyseven_state" },
  proofs: ["prf:vertex-sum-is-weighted-character-sum"],
  uses: ["def:hecke-normal-form"],
  cites: ["jones1987"],
  tags: ["hecke-algebra", "markov-trace", "vertex-model", "character", "schur-weyl"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 2 of StateSumLatticeGaugeFrobeniusAndBringWeierstrass (bean qou-3ffh). Sorry-free; CommRing." },
  ],
});
