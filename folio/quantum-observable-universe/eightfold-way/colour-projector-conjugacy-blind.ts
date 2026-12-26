import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-projector-conjugacy-blind",
  title: "A trace cannot separate a strand-interface conjugate from the generator",
  lean: {
    ref: "qou:QOU.EightfoldWay.ColourWeightObstructionsThreeGenAndSu3Fibre.h3_nonmonotone_conjugate_same_trace_and_two_plane",
  },
  uses: ["prop:flavour-colour-object-gates-blind"],
  tags: ["eightfold-way", "colour", "hecke", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 5). Covers ColourWeightObstructionsThreeGenAndSu3Fibre (Section 1). The operator inequality is checked over ℤ at q = 1 only. Section 2 (T6 three-generation counts, T(2,8) rung) is not cited: not colour content. Named premise structures ColourWeightFrobeniusShadowPremise and ColourSu3FibreRealisationPremise have no instance. Sorry-free; ring A for the cyclic functional, commutative ring with q·q⁻¹ = 1 for H_3." },
  ],
});
