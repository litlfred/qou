import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plaquette-loop-area-law",
  title: "A loop tiled by plaquettes obeys the area law, and the Creutz ratio removes the perimeter",
  lean: { ref: "qou:QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading.plaquette_loop_every_item" },
  proofs: ["prf:plaquette-loop-area-law"],
  uses: [
    "meqou-foundations:prop:plaquette-tiling-area-law-creutz-ratio",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: ["creutz1980"],
  tags: ["standard-model", "confinement", "wilson-loop", "area-law"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading.plaquette_loop_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21232." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 1 of WilsonAreaLawMultiLevelRatioAndTauGrading. PhysicalStringTensionScalePremise is a structure with no declared instance. The sewing rule is derived from orthogonal central idempotents in QOU.StandardModel.ColourWilsonLoopAreaLaw, which has no block yet. Sorry-free." },
  ],
});
