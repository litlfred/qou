import { remark } from "../../schema/builders";

export default remark({
  label: "rem:meson-unit-ratio-reading",
  title: "A reading with classical ratio 1 is not the kaon-to-pion core",
  lean: { ref: "qou:QOU.EightfoldWay.MesonRatioSelectionStatus.unit_ratio_reading_ne_p34" },
  uses: ["prop:meson-label-embedding-readings", "rem:meson-fusion-reading-not-selected"],
  tags: ["eightfold-way", "meson", "kaon-pion", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 2). Covers MesonRatioSelectionStatus. clasp_reading_pion_eq_kaon restates item 3 of prop:meson-three-four-split-bundle (group 13, not yet on main when written), so it gets no separate claim here; the block covers only the weaker-hypothesis unit-ratio exclusion and the identification of p34. Inputs flagged: integral domain with 11 nonzero; q - q^{-1} a unit for the p34 identity. Sorry-free; commutative ring." },
  ],
});
