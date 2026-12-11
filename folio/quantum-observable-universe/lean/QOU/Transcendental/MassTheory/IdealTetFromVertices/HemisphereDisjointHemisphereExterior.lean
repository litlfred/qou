import QOU.Transcendental.MassTheory.IdealTetFromVertices.SareaCirclePointUnit

/-!
# `IdealTetFromVertices`, step 2 of 4: `hemisphere_disjoint_hemisphereExterior`

Split from `QOU.Transcendental.MassTheory.IdealTetFromVertices` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetFromVertices.lean`.

Archimedean step: T3 hemisphere_disjoint_hemisphereExterior
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real
open QOU.Archimedean.HyperbolicVolume

/-- **The exterior of the hemisphere of radius `R`** — its `∞`-side.  A point is in
it iff it sits strictly above the spherical cap `z = √(R² − x² − y²)`; because the far
vertex `∞` is reached by going upward, this is the side of the geodesic plane
`hemisphere R` that contains `∞`.  It is definitionally the floor condition of the
chimney (`IdealTetrahedronRegion`), which is what makes the File-A3 identification land
on the nose. -/
def hemisphereExterior (R : ℝ) : Set (Fin 3 → ℝ) :=
  {p | Real.sqrt (R ^ 2 - (p 0) ^ 2 - (p 1) ^ 2) < p 2}

/-- The hemisphere face and its `∞`-side exterior are disjoint: on the hemisphere the
cap height `√(R²−x²−y²)` EQUALS `z`, so the strict inequality of the exterior fails.
(A sanity link between the geodesic plane `hemisphere R` and the oriented half-space
`hemisphereExterior R` cut from it.) -/
theorem hemisphere_disjoint_hemisphereExterior {R : ℝ} :
    Disjoint (hemisphere R) (hemisphereExterior R) := by
  rw [Set.disjoint_left]
  rintro p hp hpe
  simp only [hemisphere, Set.mem_setOf_eq] at hp
  simp only [hemisphereExterior, Set.mem_setOf_eq] at hpe
  have hz : Real.sqrt (R ^ 2 - (p 0) ^ 2 - (p 1) ^ 2) = p 2 := by
    have : R ^ 2 - (p 0) ^ 2 - (p 1) ^ 2 = (p 2) ^ 2 := by linarith [hp.1]
    rw [this, Real.sqrt_sq hp.2.le]
  rw [hz] at hpe
  exact lt_irrefl _ hpe

/-! ### The ideal tetrahedron -/

end QOU.Archimedean
