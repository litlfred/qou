import QOU.Transcendental.MathlibExt.IdealTetrahedron.RankOnePerpSmul

/-!
# The volume integral of an ideal tetrahedron, step 11 of 14: `area_smul_left`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.area_smul_left`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The area is linear in the first vector. -/
theorem area_smul_left (l : ℂ) (a b : Fin 2 → ℂ) : area (l • a) b = l * area a b := by
  simp only [area, Pi.smul_apply, smul_eq_mul]; ring

end MathlibExt.GeneralLinear
