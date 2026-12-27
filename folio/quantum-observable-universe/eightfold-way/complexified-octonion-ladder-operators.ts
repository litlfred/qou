import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:complexified-octonion-ladder-operators",
  title: "Ladder operators and colour singlets in the complexified octonions",
  lean: { ref: "qou:QOU.EightfoldWay.QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals.gaussOctonion_su3_singlets_and_gparity_flavour_obstruction" },
  proofs: ["prf:complexified-octonion-ladder-operators"],
  uses: ["def:octonion-algebra", "prop:color-su3-from-g2"],
  cites: ["furey2016"],
  tags: ["octonions", "colour", "clifford-algebra", "flavour", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 3 of QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals (qou-s4xb). Item 1 is gaussOctonion_witt_clifford_car; items 2 and 3 are gaussOctonion_vacuum_projectors_and_fock_ladder; items 4 and 5 are the lean.ref. Sorry-free; CommRing." },
  ],
});
