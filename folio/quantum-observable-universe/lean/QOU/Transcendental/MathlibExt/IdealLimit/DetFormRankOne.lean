import QOU.Transcendental.MathlibExt.IdealLimit.ColVecMkU

/-!
# The volume integral when the vertices go to the boundary, step 3 of 21: `detForm_rankOne`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.detForm_rankOne`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The coordinates of the rank one operator `v v*`. -/
noncomputable def rankOne (v : Fin 2 → ℂ) : Fin 4 → ℝ :=
  ![Complex.normSq (v 0), Complex.normSq (v 1), (v 0 * star (v 1)).re, (v 0 * star (v 1)).im]

/-- A rank one operator has determinant zero. -/
theorem detForm_rankOne (v : Fin 2 → ℂ) : detForm (rankOne v) = 0 := by
  simp [detForm, rankOne, Complex.normSq_apply]; ring

end MathlibExt.GeneralLinear
