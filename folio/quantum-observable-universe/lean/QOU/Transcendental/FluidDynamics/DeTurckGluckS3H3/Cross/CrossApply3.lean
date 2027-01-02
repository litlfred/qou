import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross.CrossEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus

/-!
# The cross product of `ℝ³` in coordinates: `cross_apply3`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross`.

Archimedean step: T2 `cross_apply3`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Real
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

lemma cross_apply3 (u v : EuclideanSpace ℝ (Fin 3)) (i : Fin 3) : cross u v i = u (i + 1) * v (i + 2) - u (i + 2) * v (i + 1) := by
  rw [cross_eq]; fin_cases i <;> simp

end QOU.FluidDynamics
