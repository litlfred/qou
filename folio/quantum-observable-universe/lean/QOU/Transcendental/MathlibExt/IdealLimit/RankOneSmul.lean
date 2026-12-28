import QOU.Transcendental.MathlibExt.IdealLimit.PolarFormRankOne

/-!
# The volume integral when the vertices go to the boundary, step 5 of 21: `rankOne_smul`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.rankOne_smul`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- Scaling the vector scales the rank one operator by the square of the absolute value. -/
theorem rankOne_smul (c : ℂ) (v : Fin 2 → ℂ) : rankOne (c • v) = Complex.normSq c • rankOne v := by
  funext i
  fin_cases i <;> simp [rankOne, Complex.normSq_apply] <;> ring

end MathlibExt.GeneralLinear
