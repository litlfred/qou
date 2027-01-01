import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mass-ansatz-content-dichotomy",
  title: "An ansatz that cannot be refuted predicts nothing",
  lean: {
    ref: "qou:QOU.Eightfold.AnsatzContent.vacuous_of_forces_of_unconstraining",
  },
  uses: ["rem:meson-mass-splitting", "rem:decuplet-equal-spacing", "rem:vector-meson-nonet"],
  tags: ["eightfold-way", "mass-formula", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 10). Covers AnsatzContentDichotomy (namespace QOU.Eightfold.AnsatzContent). Sorry-free; no measured value." },
  ],
});
