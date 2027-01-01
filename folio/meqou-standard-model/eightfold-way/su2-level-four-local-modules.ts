import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:su2-level-four-local-modules",
  title: "Non-self-dual local modules of the level-four simple current algebra",
  lean: {
    ref: "qou:QOU.EightfoldWay.FlavourLocalModuleSU3LevelOne.forced_modular_data",
  },
  uses: ["prop:integer-spin-rank-three-levels", "meqou-geometry-and-mass:prop:type-d-algebra-local-modules", "meqou-geometry-and-mass:prop:exceptional-algebras-local-modules"],
  cites: ["kirillov-ostrik2002", "fuchs-schellekens-schweigert1996"],
  tags: ["eightfold-way", "local-modules", "su3-level-one"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-26", body: "Restated under standing rule 2026-12-11 case 2 after the 2026-12-25/26 agreement fails: the local-module list (Kirillov--Ostrik) and the fixed-point resolution (Fuchs--Schellekens--Schweigert 1996) are named cited inputs in the statement; lean.ref is the bundle local_module_modular_data; proof rewritten as an explanation." },
    { kind: "note", date: "2026-12-27", body: "Issue #20502, bean qou-dmod. Both cited inputs are removed from the hypotheses. The list of local modules and the duality of f+ and f- are prop:type-d-algebra-local-modules (modules_D_dual). The split block is forced by the modular relation: table_forced, and forced_modular_data is the whole statement. The twist at level four is twist_four (HeckeTemperleyLieb/TLTypeDDuality.lean). Cited in the scope note only: local modules form a modular category (Kirillov-Ostrik). The probe computations/eightfold_way/condensed_flavour_w_local_modules_probe.py checks the levels k = 4n, n <= 6." },
  ],
});
