import { definition } from "../../schema/builders";

export default definition({
  label: "def:curvature-rank",
  defines: ["curvature-rank"],
  title: "Curvature-rank $r(x)$: the cup-cap depth of the curvature",
  lean: {
    ref: "qou:QOU.HeckeTL.CupCapDepth.curvatureRank",
    validation: "leanok",
  },
  uses: ["def:hecke-curvature-2-cocycle"],
  cites: ["wenzl1990", "bokutchen2014"],
  tags: [
    "curvature-rank",
    "gb-filtration",
    "normal-form",
    "hecke",
    "reduction",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Restated (owner cards 2026-12-26 21:38Z \"Read it from the trace\", 21:41Z \"On the free algebra of words\", 21:51Z \"BMW trace, cup-cap depth\"; bean qou-31mb). The old definition located F^r(T_w) in the strata of the confinement filtration, which are the same for every braid, and F is zero on H_n. The rank is now the cup-cap depth of the curvature x - s(pi x), read from the block terms of the Kauffman trace. Lean: `curvatureRank`, `one_le_curvatureRank`, `curvatureRank_section` in `HeckeTemperleyLieb/CupCapDepth.lean`, over any commutative ring." },
  ],
});
