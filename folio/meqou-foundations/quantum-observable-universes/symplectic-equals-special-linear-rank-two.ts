import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:symplectic-equals-special-linear-rank-two",
  title: "In rank two, symplectic means determinant one",
  lean: { ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.symplectic_eq_special_linear" },
  proofs: ["prf:symplectic-equals-special-linear-rank-two"],
  uses: ["thm:su2-emergence", "def:quantum-gauge-group"],
  tags: ["gauge-groups", "lie-algebras", "symplectic"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-tnpg. lean.ref now names one theorem that states every item; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 1 of Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting. Group version inSp2Group_iff_det_eq_one; item 3 sp2_cartanH_centralizer_one_param. Sorry-free; CommRing." },
  ],
});
