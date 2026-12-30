import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:five-two-triangulation-classes-agree",
  title: "The two $5_2$ triangulation classes differ by an element of order $3$ over the trace field",
  lean: {
    ref: "qou:QOU.Archimedean.FiveTwoTriangulationDifference.five_two_comparison_statement",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:prop:pre-archimedean-five-two-bloch-class", "prop:five-two-four-ideal-tetrahedra", "thm:five-two-complement"],
  cites: ["suslin1991", "dupont-sah1982"],
  tags: ["bloch-group", "five-two-knot", "pre-archimedean", "five-term-relation"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "Statement completed: exact difference, equality with a root of x^2 - x + 1, order 3 over the trace field. Lean: `QOU/MassTheory/FiveTwoTriangulationDifference.lean` (`five_two_comparison_statement`), on `PreBlochSymmetry.lean` (Dupont–Sah symmetries over a commutative ring), `PreBlochPlace.lean` (maps from a place) and `PreBlochPrincipalPlace.lean` (the place of a principal prime). Standard axioms only. The Dupont–Sah symmetry, cited until now, is proved.",
    },
    {
      kind: "status",
      date: "2026-12-15",
      body:
        "Lean: `QOU/MassTheory/FiveTwoTriangulationComparison.lean` (namespace `QOU.Archimedean.FiveTwoShapeBloch`), sorry-free, lean-direct exit 0; axioms `propext`, `Classical.choice`, `Quot.sound`. The seven five-term relations are the pairs (ε, ε+ε²), (ε, ε²), (−ε, ε²), (−ε, −ε⁻⁴), (ε⁻¹, ε), (ε⁻¹, ε⁻²), (−ε⁻¹, ε⁻²), found by integer row reduction over the twelve units ±εᵏ with 1 − (±εᵏ) also of that form. Regulator corollary: `QOU/Transcendental/MassTheory/FiveTwoShapeRegulator/Layered.lean`, `regulator_layeredClass`.",
    },
  ],
});
