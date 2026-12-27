import QOU.Transcendental.MathlibExt.KhesinClosed.Det3Map.Det3Map

/-!
# The triple product and linear maps

The triple product of three vectors of `ℝ³` is their determinant (`det3_eq_basis_det`). A linear
map multiplies it by its determinant (`det3_map`, `det3_columns`).

Archimedean step: T2 det3_columns
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The determinant of a linear map is the triple product of its columns. -/
lemma det3_columns (f : E3 →ₗ[ℝ] E3) :
    det3 (f (Pi.single 0 1)) (f (Pi.single 1 1)) (f (Pi.single 2 1)) = LinearMap.det f := by
  rw [det3_map]
  simp [det3_expand]

end MathlibExt.KhesinClosed
