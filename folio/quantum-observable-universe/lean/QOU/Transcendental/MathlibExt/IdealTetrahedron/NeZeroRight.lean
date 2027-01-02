import QOU.Transcendental.MathlibExt.IdealTetrahedron.NeZeroLeft

/-!
# The volume integral of an ideal tetrahedron, step 4 of 14: `ne_zero_right`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.ne_zero_right`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The second vector of a basis is not zero. -/
theorem ne_zero_right {a b : Fin 2 → ℂ} (h : area a b ≠ 0) : b ≠ 0 := by
  rintro rfl; exact h (by simp [area])

end MathlibExt.GeneralLinear
