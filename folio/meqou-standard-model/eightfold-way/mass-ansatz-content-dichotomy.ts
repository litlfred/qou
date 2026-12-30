import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mass-ansatz-content-dichotomy",
  title: "An ansatz that cannot be refuted predicts nothing",
  lean: {
    ref: "qou:QOU.Eightfold.AnsatzContent.ansatz_content_every_item",
  },
  uses: ["rem:meson-mass-splitting", "rem:decuplet-equal-spacing", "rem:vector-meson-nonet"],
  tags: ["eightfold-way", "mass-formula", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Eightfold.AnsatzContent.ansatz_content_every_item (QOU/EightfoldWay/AnsatzContentEveryItem.lean); before, it named vacuous_of_forces_of_unconstraining only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-8imb group 10). Covers AnsatzContentDichotomy (namespace QOU.Eightfold.AnsatzContent). Sorry-free; no measured value." },
  ],
});
