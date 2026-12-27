import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:su2-level-four-conformal-embedding",
  title: "Why level four: the conformal embedding into SU(3) at level one",
  lean: {
    ref: "qou:QOU.EightfoldWay.FlavourLevelFourConformal.su2_level_four_conformal_embedding",
  },
  uses: ["prop:su2-level-four-local-modules", "prop:commutative-algebras-away-from-roots"],
  cites: ["kirillov-ostrik2002"],
  tags: ["eightfold-way", "conformal-embedding", "dynkin-index"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-27", body: "The statement at real q no longer cites a criterion for etale algebras: it is prop:commutative-algebras-away-from-roots (issue #20532, bean qou-etrq); the hypothesis at real q > 1 is isUnit_pow_sub_one_of_one_lt in HeckeTemperleyLieb/TLGenericCommAlgebra.lean." },
  ],
});
