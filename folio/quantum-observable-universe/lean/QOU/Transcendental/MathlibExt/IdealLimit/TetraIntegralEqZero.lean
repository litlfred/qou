import QOU.Transcendental.MathlibExt.IdealLimit.TetraIntegralSmul

/-!
# The volume integral when the vertices go to the boundary, step 12 of 21: `tetraIntegral_eq_zero`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tetraIntegral_eq_zero`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The degenerate simplices have no volume. -/
theorem tetraIntegral_eq_zero {x y z w : Fin 4 → ℝ} (h : det4 x y z w = 0) : tetraIntegral x y z w = 0 := by
  rw [tetraIntegral, h, mul_zero, zero_mul]

end MathlibExt.GeneralLinear
