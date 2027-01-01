import { remark } from "../../schema/builders";

export default remark({
  label: "rem:three-strand-lepton-and-baryon-words-scope",
  title: "What writhe and strand permutation say about three-strand words",
  lean: { ref: "qou:QOU.EightfoldWay.QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals.writheSignLepton_and_hypercharge_nonfactorisation" },
  uses: ["prop:linking-does-not-fix-charge", "rem:linking-words-particle-reading", "meqou-foundations:conj:framed-braid-levi-grading-invariant","prop:quark-word-mass-determinant"],
  tags: ["standard-model", "braid-words", "hypercharge", "leptons", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 2 of QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals (qou-h0zz). Sorry-free." },
  ],
});
