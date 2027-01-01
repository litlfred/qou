import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-difference-prolongation-scope",
  title: "What a non-classical prolongation would have to supply",
  interprets: "prop:sw-classical-jet-exactness",
  lean: { ref: "qou:QOU.EightfoldWay.QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals.qdiffProlongationPremise_two_step_and_classical_exclusion" },
  uses: ["prop:sw-classical-jet-exactness", "prop:colour-cubic-inversion-symmetry"],
  tags: ["brings-surface", "q-difference", "prolongation", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 1 (second half) of QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals. Sorry-free." },
  ],
});
