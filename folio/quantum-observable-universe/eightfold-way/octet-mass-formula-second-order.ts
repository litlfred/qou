import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:octet-mass-formula-second-order",
  title: "At second order the octet mass formulas constrain nothing",
  lean: {
    ref: "qou:QOU.Eightfold.GellMannOkuboSecondOrder.gmo_second_order",
  },
  uses: ["rem:meson-mass-splitting", "rem:decuplet-equal-spacing"],
  cites: ["okubo1962"],
  tags: ["eightfold-way", "meson", "baryon", "mass-formula", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb group 7). Covers GellMannOkuboSecondOrder (statement and proof). Sorry-free." },
  ],
});
