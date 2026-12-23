import QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra
import BraidKnotOctonion.GluingBridge

/-!
# The trefoil's flat solution of its edge equations

Backs `thm:gluing-equations-do-not-detect-hyperbolicity` (the italic claim).  The trefoil's
two-tetrahedron triangulation (edge-exponent rows `(1,2,2;2,1,2)` and `(1,0,0;0,1,0)`)
with shapes `z₀ = −1`, `z₁ = 2` satisfies BOTH edge equations, both shapes are real
(flat), and the total Bloch–Wigner volume is `0`.

Cited, not proved: that this triangulation triangulates the trefoil complement, and that
the trefoil complement is Seifert fibred and hence not hyperbolic [thurston1978].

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

end QOU.MassTheory.Backing.GluingEquationsDoNotDetectHyperbolicity
