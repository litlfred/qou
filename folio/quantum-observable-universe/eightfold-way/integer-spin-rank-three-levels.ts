import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:integer-spin-rank-three-levels",
  title: "Integer-spin parts of rank three: levels four and five",
  lean: {
    ref: "qou:QOU.EightfoldWay.FlavourEvenPartLevel.rank_three_no_invertible_iff",
  },
  uses: ["prop:primitive-braid-rep-conductor-seven"],
  cites: [],
  tags: ["eightfold-way", "su2-level", "rank-three"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
