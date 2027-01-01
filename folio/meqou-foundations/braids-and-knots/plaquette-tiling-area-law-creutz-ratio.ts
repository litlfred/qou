import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plaquette-tiling-area-law-creutz-ratio",
  renamedFrom: ["prop:plaquette-loop-area-law"],
  title: "Plaquette-tiled rectangular loops obey the area law and the division-free Creutz identity",
  lean: {
    ref: "qou:QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading.plaquette_loop_every_item",
  },
  proofs: ["prf:plaquette-tiling-area-law-creutz-ratio"],
  uses: ["def:aether-parameter"],
  cites: ["creutz1980"],
  tags: ["plaquette-tiling", "area-law", "creutz-ratio", "ordered-rings"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "lean.ref names one theorem that states every item of the block: QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading.plaquette_loop_every_item. Axioms propext, Classical.choice, Quot.sound at most.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body: "Section 1 of `WilsonAreaLawMultiLevelRatioAndTauGrading.lean`. `PhysicalStringTensionScalePremise` is a structure with no declared instance. Sorry-free.",
    },
  ],
});
