import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:su2-level-four-local-modules",
  title: "Non-self-dual local modules of the level-four simple current algebra",
  lean: {
    ref: "qou:QOU.EightfoldWay.FlavourLocalModuleSU3LevelOne.local_module_modular_data",
  },
  uses: ["prop:integer-spin-rank-three-levels"],
  cites: ["kirillov-ostrik2002", "fuchs-schellekens-schweigert1996"],
  tags: ["eightfold-way", "local-modules", "su3-level-one"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-26", body: "Restated under standing rule 2026-12-11 case 2 after the 2026-12-25/26 agreement fails: the local-module list (Kirillov--Ostrik) and the fixed-point resolution (Fuchs--Schellekens--Schweigert 1996) are named cited inputs in the statement; lean.ref is the bundle local_module_modular_data; proof rewritten as an explanation." },
  ],
});
