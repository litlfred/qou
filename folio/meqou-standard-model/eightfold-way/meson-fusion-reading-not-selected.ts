import { remark } from "../../schema/builders";

export default remark({
  label: "rem:meson-fusion-reading-not-selected",
  title: "The fusion reading of the kaon core does not select itself",
  lean: { ref: "qou:QOU.EightfoldWay.MesonFusionReadingNotSelected.fusion_rules_differ_at_five" },
  uses: ["thm:strange-fusion-pair-selection-and-dashen-shift"],
  tags: ["eightfold-way", "meson", "kaon", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 8). Covers MesonFusionReadingNotSelected. Sorry-free." },
  ],
});
