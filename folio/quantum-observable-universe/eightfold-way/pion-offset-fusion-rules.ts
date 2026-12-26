import { remark } from "../../schema/builders";

export default remark({
  label: "rem:pion-offset-fusion-rules",
  title: "Pion-normalised fusion rules do not give the kaon-to-pion core",
  lean: { ref: "qou:QOU.EightfoldWay.PionOffsetFusionRules.rule_lowest_highest_ne" },
  uses: ["rem:meson-fusion-reading-not-selected"],
  tags: ["eightfold-way", "meson", "kaon-pion", "fusion", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 2). Covers PionOffsetFusionRules. Inputs flagged: the five rules and the normalisation F(h,h) = 1 are preregistered choices; half-sums 3 (pion) and 4 (kaon) are assigned. Each refutation is at t = 2 only. Sorry-free; Z[t] read through integer t." },
  ],
});
