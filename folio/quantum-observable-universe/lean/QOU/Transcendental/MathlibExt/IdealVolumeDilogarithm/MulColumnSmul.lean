import QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm.AreaMulColumn

/-!
# The ideal volume integral is a multiple of the Bloch–Wigner function, step 3 of 12: `mulColumn_smul`

The overview is in `QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.mulColumn_smul`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

open QOU.Archimedean

/-- The action on columns is linear over the scalars. -/
theorem mulColumn_smul (g : Plane) (l : ℂ) (v : Fin 2 → ℂ) : mulColumn g (l • v) = l • mulColumn g v := by
  funext i; simp only [mulColumn, Pi.smul_apply, smul_eq_mul]; ring

end MathlibExt.GeneralLinear
