import QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm.ColVecMul

/-!
# The ideal volume integral is a multiple of the Bloch–Wigner function, step 2 of 12: `area_mulColumn`

The overview is in `QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.area_mulColumn`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

open QOU.Archimedean

/-- The area is multiplied by the determinant. -/
theorem area_mulColumn (g : Plane) (v w : Fin 2 → ℂ) : area (mulColumn g v) (mulColumn g w) = area (colVec g 0) (colVec g 1) * area v w := by
  simp only [area, mulColumn, colVec]; ring

end MathlibExt.GeneralLinear
