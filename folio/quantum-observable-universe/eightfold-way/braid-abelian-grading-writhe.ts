import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-abelian-grading-writhe",
  title: "An additive grading of braid words is a multiple of the writhe",
  lean: { ref: "qou:QOU.EightfoldWay.BraidAbelianGradings.hom_eq_zpow_writhe" },
  uses: ["rem:flavor-charge-assignments"],
  cites: ["artin1925"],
  tags: ["eightfold-way", "braid-group", "writhe", "flavour-charges", "hypercharge"],
  proofs: ["prf:braid-abelian-grading-writhe"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 6). Covers BraidAbelianGradings. Hypotheses: a group G, generators satisfying the braid relation between neighbours, a homomorphism into a commutative group. Does not use the far-commutation relation and does not prove the abelianisation of B_n (Artin, cited). The pure-braid linking-number count C(n,2) is only the arithmetic fact choose_two_eq_three_iff. Sorry-free; any group." },
  ],
});
