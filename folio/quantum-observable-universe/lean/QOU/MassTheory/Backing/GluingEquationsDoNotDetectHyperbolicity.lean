import QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra
import BraidKnotOctonion.GluingBridge
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing

/-!
# The trefoil's flat solution of its edge equations

Backs `thm:gluing-equations-do-not-detect-hyperbolicity`. The gluing `flatGluing` of two ideal tetrahedra has the edge
exponent rows `(1,2,2;2,1,2)` and `(1,0,0;0,1,0)`. The shapes `z₀ = −1`, `z₁ = 2` satisfy both edge equations, both shapes
are real (flat), and the total Bloch–Wigner volume is `0`. The glued space is not hyperbolic
(`flat_solution_not_hyperbolic`).

The gluing is a triangulation of the trefoil complement; that is not used and not proved here.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/gluing-equations-do-not-detect-hyperbolicity.md
-/

namespace QOU.MassTheory.Backing.GluingEquationsDoNotDetectHyperbolicity

open QOU.Knot.FlatTet QOU.MathlibExt

/-- **Theorem (`thm:gluing-equations-do-not-detect-hyperbolicity`, trefoil claim).**
The shapes are the rationals `−1` and `2`; the shaped triangulation satisfies every edge
gluing equation of the trefoil's gluing data; every shape is flat (`Im z = 0`); and the
total volume is `0`. -/
theorem trefoil_flat_solution :
    (trefoilTriangulation.tet 0).z = ((-1 : ℚ) : ℂ)
      ∧ (trefoilTriangulation.tet 1).z = ((2 : ℚ) : ℂ)
      ∧ trefoilTriangulation.SatisfiesEdgeEquations trefoilGluing
      ∧ (∀ i, (trefoilTriangulation.tet i).IsFlat)
      ∧ trefoilTriangulation.volume = 0 := by
  refine ⟨?_, ?_, trefoil_satisfiesEdgeEquations, trefoil_flat, trefoil_volume_zero⟩
  · simp [trefoilTriangulation, trefoilShape₀]
  · simp [trefoilTriangulation, trefoilShape₁]

open QOU.Core.IdealGluingCombinatorics QOU.HyperbolicVolume.TopologicalGluing in
/-- **The edge equations have a solution on a space that is not hyperbolic.** The edge rows of `trefoilGluing` are those of
the face pairing `flatGluing`; the shapes `−1`, `2` satisfy the edge equations and are flat, with total volume `0`; and the
space glued from the two ideal tetrahedra has no complete hyperbolic structure of finite volume. -/
theorem flat_solution_not_hyperbolic :
    ((∀ i c, trefoilGluing.exp 0 i c = flatGluing.edgeRow (0, 0, 2) 10 (i, c)) ∧
      ∀ i c, trefoilGluing.exp 1 i c = flatGluing.edgeRow (0, 0, 1) 2 (i, c)) ∧
    ((trefoilTriangulation.tet 0).z = ((-1 : ℚ) : ℂ) ∧ (trefoilTriangulation.tet 1).z = ((2 : ℚ) : ℂ) ∧
      trefoilTriangulation.SatisfiesEdgeEquations trefoilGluing ∧ (∀ i, (trefoilTriangulation.tet i).IsFlat) ∧
      trefoilTriangulation.volume = 0) ∧
    ¬ QOU.HyperbolicVolume.IsHyperbolicOfFiniteVolume (GluedSimplices flatGluing) :=
  ⟨⟨fun i c => (flatGluing_rows.2.1.2 i c).symm, fun i c => (flatGluing_rows.1.2 i c).symm⟩, trefoil_flat_solution,
    QOU.HyperbolicVolume.flatGluing_not_hyperbolic⟩

end QOU.MassTheory.Backing.GluingEquationsDoNotDetectHyperbolicity
