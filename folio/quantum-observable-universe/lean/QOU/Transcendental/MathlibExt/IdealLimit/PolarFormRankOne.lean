import QOU.Transcendental.MathlibExt.IdealLimit.DetFormRankOne

/-!
# The volume integral when the vertices go to the boundary, step 4 of 21: `polarForm_rankOne`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.polarForm_rankOne`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The polar form of two rank one operators is the square of the area of the two vectors. -/
theorem polarForm_rankOne (v w : Fin 2 → ℂ) : polarForm (rankOne v) (rankOne w) = Complex.normSq (area v w) := by
  simp [polarForm, rankOne, Complex.normSq_apply, area]; ring

end MathlibExt.GeneralLinear
