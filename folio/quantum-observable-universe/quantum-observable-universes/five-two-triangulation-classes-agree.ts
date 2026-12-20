import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:five-two-triangulation-classes-agree",
  title: "The two $5_2$ triangulation classes agree up to $3$-torsion",
  lean: {
    ref: "qou:QOU.Archimedean.FiveTwoShapeBloch.three_smul_fiveTwoClass_eq",
    validation: "not_checked",
  },
  uses: ["prop:pre-archimedean-five-two-bloch-class"],
  cites: ["suslin1991", "dupont-sah1982"],
  tags: ["bloch-group", "five-two-knot", "pre-archimedean", "five-term-relation"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body:
        "Lean: `QOU/MassTheory/FiveTwoTriangulationComparison.lean` (namespace `QOU.Archimedean.FiveTwoShapeBloch`), sorry-free, lean-direct exit 0; axioms `propext`, `Classical.choice`, `Quot.sound`. The seven five-term relations are the pairs (ε, ε+ε²), (ε, ε²), (−ε, ε²), (−ε, −ε⁻⁴), (ε⁻¹, ε), (ε⁻¹, ε⁻²), (−ε⁻¹, ε⁻²), found by integer row reduction over the twelve units ±εᵏ with 1 − (±εᵏ) also of that form. Regulator corollary: `QOU/Transcendental/MassTheory/FiveTwoShapeRegulator/Layered.lean`, `regulator_layeredClass`.",
    },
  ],
});
