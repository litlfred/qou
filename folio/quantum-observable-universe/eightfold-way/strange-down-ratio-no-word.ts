import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strange-down-ratio-no-word",
  title: "No single braid word gives the strange-to-down mass ratio 2[3][4] − 1",
  lean: {
    ref: "qou:QOU.EightfoldWay.StrangeDownRatioAnyWord.no_word_gives_strange_down_ratio",
  },
  uses: [],
  tags: ["eightfold-way", "strange-quark", "mass-identity", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Covers StrangeDownRatioAnyWord (statement), StrangeDownRatioFromGenerationWords (proof), StrangeDownRatioSumOfWords (scope remark). Sorry-free." },
    { kind: "note", date: "2026-12-26", body: "Restated under standing rule 2026-12-11 case 2 after the 2026-12-26 agreement fail: 'any colour count' narrowed to two labels and one to three colours (new Lean card_fixedLabelling_colour, coloured_ratio_ne_target); the T(2,2k) sentence kept with its Lean (StrangeDownRatioFromGenerationWords); lean.ref is the bundle no_word_gives_strange_down_ratio; proof rewritten as an explanation." },
  ],
});
