import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:su2-level-four-conformal-embedding",
  title: "Why level four: the conformal embedding into SU(3) at level one",
  lean: {
    ref: "qou:QOU.EightfoldWay.FlavourLevelFourConformal.su2_level_four_conformal_embedding",
  },
  uses: ["prop:su2-level-four-local-modules"],
  cites: ["kirillov-ostrik2002"],
  tags: ["eightfold-way", "conformal-embedding", "dynkin-index"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
