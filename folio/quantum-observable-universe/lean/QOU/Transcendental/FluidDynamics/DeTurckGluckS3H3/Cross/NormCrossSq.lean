import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross.CrossApply3
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross.Inner3
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus

/-!
# The cross product of `ℝ³` in coordinates: `norm_cross_sq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross`.

Archimedean step: T2 `norm_cross_sq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Real
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

lemma norm_cross_sq (u v : EuclideanSpace ℝ (Fin 3)) : ‖cross u v‖ ^ 2 = ‖u‖ ^ 2 * ‖v‖ ^ 2 - (inner ℝ u v : ℝ) ^ 2 := by
  rw [← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, inner3, inner3, inner3, inner3]
  simp only [cross_apply3]
  simp
  ring

end QOU.FluidDynamics
