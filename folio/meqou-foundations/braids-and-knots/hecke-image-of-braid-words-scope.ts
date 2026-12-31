import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hecke-image-of-braid-words-scope",
  title: "Discrete functor laws on braid words versus open groupoid faithfulness",
  interprets: "conj:groupoid-hecke-realization",
  lean: {
    ref: "qou:QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents.braidGroupoidFunctor_laws",
  },
  uses: ["prop:hecke-braid-three-faithful", "conj:groupoid-hecke-realization"],
  tags: ["hecke-algebra", "braid-groupoid", "scope"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C rem:hecke-image-of-braid-words. GaugeHeckeContinuumBundlePremise has no instance; discrete functor laws and ordered-ring B_2 non-torsion are sorry-free.",
    },
  ],
});
