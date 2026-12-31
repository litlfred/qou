import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plaquette-tiling-area-law-creutz-ratio",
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
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C prop:plaquette-loop-area-law. Proved sorry-free in WilsonAreaLawMultiLevelRatioAndTauGrading.lean:960.",
    },
  ],
});
