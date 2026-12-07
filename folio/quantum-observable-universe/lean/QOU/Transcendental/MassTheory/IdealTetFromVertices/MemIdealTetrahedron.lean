import QOU.Transcendental.MassTheory.IdealTetFromVertices.HemisphereDisjointHemisphereExterior

/-!
# `IdealTetFromVertices`, step 3 of 4: `mem_idealTetrahedron`

Split from `QOU.Transcendental.MassTheory.IdealTetFromVertices` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetFromVertices.lean`.

Archimedean step: T1 mem_idealTetrahedron
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real
open QOU.Archimedean.HyperbolicVolume

/-- **The Milnor-normalized ideal tetrahedron with far vertex `∞` and three finite
vertices `P₁, P₂, P₃` on the unit circle**, as the intersection of its four geodesic
half-spaces, each oriented toward the interior.

Three vertical faces (each through `∞` and two finite vertices, oriented toward the
opposite vertex) and one hemisphere face (the unit hemisphere through the three finite
vertices, oriented toward `∞`).  This is an *independent* object: it is defined from
the four ideal vertices via File-A1 geodesic half-spaces, with **no** reference to
`chordHalfplane` or `inscribedTriangle`.  File A3 proves it equals the chimney.

The three finite vertices are taken on the unit circle (Milnor normalization), so the
hemisphere face is `hemisphere 1`; see `vertices_on_unit_hemisphere`.  For finite
vertices off the unit circle the hemisphere face would be their circumscribed
hemisphere — the deferred general case flagged in File A1. -/
def idealTetrahedron (P₁ P₂ P₃ : ℝ × ℝ) : Set (Fin 3 → ℝ) :=
  hemisphereExterior 1
    ∩ verticalHalfSpaceThrough P₂ P₃ P₁
    ∩ verticalHalfSpaceThrough P₁ P₃ P₂
    ∩ verticalHalfSpaceThrough P₁ P₂ P₃

/-- Membership in the ideal tetrahedron unfolded to its four half-space conditions. -/
theorem mem_idealTetrahedron {P₁ P₂ P₃ : ℝ × ℝ} {p : Fin 3 → ℝ} :
    p ∈ idealTetrahedron P₁ P₂ P₃ ↔
      p ∈ hemisphereExterior 1
      ∧ p ∈ verticalHalfSpaceThrough P₂ P₃ P₁
      ∧ p ∈ verticalHalfSpaceThrough P₁ P₃ P₂
      ∧ p ∈ verticalHalfSpaceThrough P₁ P₂ P₃ := by
  simp only [idealTetrahedron, Set.mem_inter_iff]
  tauto

end QOU.Archimedean
