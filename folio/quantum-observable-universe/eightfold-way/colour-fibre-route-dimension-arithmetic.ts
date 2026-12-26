import { remark } from "../../schema/builders";

export default remark({
  label: "rem:colour-fibre-route-dimension-arithmetic",
  title: "Dimension arithmetic for candidate colour fibres",
  lean: {
    ref: "qou:QOU.EightfoldWay.ColourWeightObstructionsThreeGenAndSu3Fibre.colour_fibre_route_dimension_classification",
  },
  uses: ["prop:colour-projector-conjugacy-blind", "prop:color-su3-from-g2"],
  tags: ["eightfold-way", "colour", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 5). Covers ColourWeightObstructionsThreeGenAndSu3Fibre (Section 3). The route classification is decide/omega arithmetic; the geometric readings are not formalised. Named premise structure ColourSu3FibreRealisationPremise has no instance. Sorry-free; ℕ for the dimension facts, commutative ring with q·q⁻¹ = 1 for the identities." },
  ],
});
