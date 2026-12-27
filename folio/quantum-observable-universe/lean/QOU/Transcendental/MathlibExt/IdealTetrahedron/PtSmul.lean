import QOU.Transcendental.MathlibExt.IdealTetrahedron.AreaSmulRight

/-!
# The volume integral of an ideal tetrahedron, step 13 of 14: `pt_smul`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.pt_smul`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The points that approach a line scale with the vector. -/
theorem pt_smul (l : ℂ) (v : Fin 2 → ℂ) (n : ℕ) : rankOne (l • v) + cornerScale n ^ 2 • rankOne (perpVec (l • v)) =
    Complex.normSq l • (rankOne v + cornerScale n ^ 2 • rankOne (perpVec v)) := by
  rw [rankOne_smul, rankOne_perp_smul, smul_add, smul_comm]

end MathlibExt.GeneralLinear
