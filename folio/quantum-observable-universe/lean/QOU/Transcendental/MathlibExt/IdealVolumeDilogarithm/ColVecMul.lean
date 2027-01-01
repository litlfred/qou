import QOU.Transcendental.MathlibExt.IdealTetrahedron

/-!
# The ideal volume integral is a multiple of the Bloch–Wigner function, step 1 of 12: `colVec_mul`

The overview is in `QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.colVec_mul`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

open QOU.Archimedean

/-- The action of an operator on vectors. -/
noncomputable def mulColumn (g : Plane) (v : Fin 2 → ℂ) : Fin 2 → ℂ := fun i => matEntry g i 0 * v 0 + matEntry g i 1 * v 1

/-- The columns of a product. -/
theorem colVec_mul (g b : Plane) (j : Fin 2) : colVec (g * b) j = mulColumn g (colVec b j) := funext fun i => matEntry_mul g b i j

end MathlibExt.GeneralLinear
