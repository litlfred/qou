import { remark } from "../../schema/builders";

export default remark({
  label: "rem:higgs-vacuum-count-unbounded",
  title: "The bidoublet vacuum does not fix the number of Higgs objects",
  lean: { ref: "qou:QOU.StandardModel.VertexGraphHiggsCount.family_vacua_ne_zero" },
  uses: ["def:higgs-bidoublet-vacuum"],
  tags: ["higgs", "vacuum", "exact-pairing", "rigid-category"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers VertexGraphHiggsCount. Mathlib monoidal categories with exact pairings. Sorry-free." },
  ],
});
