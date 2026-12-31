import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hecke-image-of-braid-words",
  title: "What is proved about the Hecke image of braid words, and what the realization conjecture adds",
  interprets: "conj:gauge-hecke-realization",
  lean: { ref: "qou:QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents.braidGroupoidFunctor_laws" },
  uses: [
    "meqou-foundations:rem:hecke-image-of-braid-words-scope",
    "prop:gauge-hecke-braid-three-faithful",
    "conj:gauge-hecke-realization",
  ],
  tags: ["standard-model", "hecke-algebra", "braid-groupoid", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 1 of GaugeHeckeGroupoidRgScaleAndBringTritangents. GaugeHeckeContinuumBundlePremise has no instance. Sorry-free." },
  ],
});
