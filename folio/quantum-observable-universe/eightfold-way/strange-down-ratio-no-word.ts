import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strange-down-ratio-no-word",
  title: "No single braid word gives the strange-to-down mass ratio 2[3][4] − 1",
  lean: {
    ref: "qou:QOU.EightfoldWay.StrangeDownRatioAnyWord.word_mass_ratio_ne_target",
  },
  uses: [],
  tags: ["eightfold-way", "strange-quark", "mass-identity", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Covers StrangeDownRatioAnyWord (statement), StrangeDownRatioFromGenerationWords (proof), StrangeDownRatioSumOfWords (scope remark). Sorry-free." },
  ],
});
