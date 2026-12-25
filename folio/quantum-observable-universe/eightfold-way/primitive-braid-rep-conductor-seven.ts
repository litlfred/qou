import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:primitive-braid-rep-conductor-seven",
  title: "A primitive complex three-dimensional braid representation has conductor seven",
  lean: {
    ref: "qou:QOU.EightfoldWay.FlavourLevelSelection.level_eq_seven",
  },
  uses: [],
  cites: ["blichfeldt1917"],
  tags: ["eightfold-way", "braid-group", "conductor"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
