import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hecke-image-of-braid-words-scope",
  renamedFrom: ["rem:hecke-image-of-braid-words"],
  title: "What is proved about the Hecke image of braid words, and what the realization conjecture adds",
  interprets: "conj:groupoid-hecke-realization",
  lean: {
    ref: "qou:QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents.braidGroupoidFunctor_laws",
  },
  uses: ["prop:hecke-braid-three-faithful", "conj:groupoid-hecke-realization"],
  tags: ["hecke-algebra", "braid-groupoid", "scope"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Section 1 of `GaugeHeckeGroupoidRgScaleAndBringTritangents.lean`. `GaugeHeckeContinuumBundlePremise` has no instance; discrete functor laws and ordered-ring `B_2` non-torsion are sorry-free.",
    },
  ],
});
