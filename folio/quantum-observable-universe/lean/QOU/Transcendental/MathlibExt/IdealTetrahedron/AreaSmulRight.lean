import QOU.Transcendental.MathlibExt.IdealTetrahedron.AreaSmulLeft

/-!
# The volume integral of an ideal tetrahedron, step 12 of 14: `area_smul_right`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.area_smul_right`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The area is linear in the second vector. -/
theorem area_smul_right (l : ℂ) (a b : Fin 2 → ℂ) : area a (l • b) = l * area a b := by
  simp only [area, Pi.smul_apply, smul_eq_mul]; ring

end MathlibExt.GeneralLinear
