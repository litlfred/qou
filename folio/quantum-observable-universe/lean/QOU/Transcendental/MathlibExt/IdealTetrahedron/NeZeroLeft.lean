import QOU.Transcendental.MathlibExt.IdealTetrahedron.ExistsPt

/-!
# The volume integral of an ideal tetrahedron, step 3 of 14: `ne_zero_left`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.ne_zero_left`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The integral over the simplex with corners at infinity. -/
noncomputable def idealIntegral (a b c e : Fin 2 → ℂ) : ℝ := tetraIntegral (rankOne a) (rankOne b) (rankOne c) (rankOne e)

/-- The first vector of a basis is not zero. -/
theorem ne_zero_left {a b : Fin 2 → ℂ} (h : area a b ≠ 0) : a ≠ 0 := by
  rintro rfl; exact h (by simp [area])

end MathlibExt.GeneralLinear
