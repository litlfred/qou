import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:symplectic-equals-special-linear-rank-two",
  title: "In rank two, symplectic means determinant one",
  lean: { ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.inSp2_iff_inSl2" },
  proofs: ["prf:symplectic-equals-special-linear-rank-two"],
  uses: ["thm:su2-emergence", "def:quantum-gauge-group"],
  tags: ["gauge-groups", "lie-algebras", "symplectic"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 1 of Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting. Group version inSp2Group_iff_det_eq_one; item 3 sp2_cartanH_centralizer_one_param. Sorry-free; CommRing." },
  ],
});
