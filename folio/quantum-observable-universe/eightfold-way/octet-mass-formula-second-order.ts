import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:octet-mass-formula-second-order",
  title: "At second order the octet mass formulas constrain nothing",
  lean: {
    ref: "qou:QOU.Eightfold.GellMannOkuboSecondOrder.gmo_second_order_every_item",
  },
  uses: ["rem:meson-mass-splitting", "rem:decuplet-equal-spacing"],
  cites: ["okubo1962"],
  tags: ["eightfold-way", "meson", "baryon", "mass-formula", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Eightfold.GellMannOkuboSecondOrder.gmo_second_order_every_item (QOU/EightfoldWay/SecondOrderEveryItem.lean); before, it named gmo_second_order only. All masses are multiplied by 16, so no division occurs. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-25", body: "(Superseded 2026-12-28.) KG backfill (bean qou-8imb group 7). Covers GellMannOkuboSecondOrder (statement and proof). Sorry-free." },
  ],
});
