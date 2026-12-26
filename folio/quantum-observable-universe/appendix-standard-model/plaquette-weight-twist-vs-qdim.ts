import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plaquette-weight-twist-vs-qdim",
  title: "The ribbon-twist weight and the quantum-dimension degree pick the same leading surfaces",
  lean: { ref: "qou:QOU.StandardModel.ColourPlaquetteWeightBridge.same_leading_terms" },
  uses: ["prop:character-expansion-order", "def:knot-operator-energy"],
  tags: ["confinement", "wilson-loop", "area-law", "quantum-dimension", "ribbon-twist"],
  proofs: ["prf:plaquette-weight-twist-vs-qdim"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourPlaquetteWeightBridge (epic qou-f2xg). Polynomials over ℤ for the degrees; surfaces over any commutative ring. Sorry-free, no measured value." },
  ],
});
