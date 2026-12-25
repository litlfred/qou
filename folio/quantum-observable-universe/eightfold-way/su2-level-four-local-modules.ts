import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:su2-level-four-local-modules",
  title: "Non-self-dual local modules of the level-four simple current algebra",
  lean: {
    ref: "qou:QOU.EightfoldWay.FlavourLocalModuleSU3LevelOne.S_sq_eq_C",
  },
  uses: ["prop:integer-spin-rank-three-levels"],
  cites: ["kirillov-ostrik2002", "fuchs-schellekens-schweigert1996"],
  tags: ["eightfold-way", "local-modules", "su3-level-one"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
