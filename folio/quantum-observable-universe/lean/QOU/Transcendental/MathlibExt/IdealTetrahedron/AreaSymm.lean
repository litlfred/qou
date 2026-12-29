import QOU.Transcendental.MathlibExt.IdealTetrahedron.NeZeroRight

/-!
# The volume integral of an ideal tetrahedron, step 5 of 14: `area_symm`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.area_symm`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The area is alternating. -/
theorem area_symm (a b : Fin 2 → ℂ) : area b a = -area a b := by unfold area; ring

end MathlibExt.GeneralLinear
