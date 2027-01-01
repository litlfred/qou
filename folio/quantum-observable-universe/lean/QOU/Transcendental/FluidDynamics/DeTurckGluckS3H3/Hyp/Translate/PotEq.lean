import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.DistMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.KfEq

/-!
# The Biot–Savart integral in hyperbolic space as a convolution: `pot_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate`.

Archimedean step: T2 `pot_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- The potential. -/
lemma pot_eq (V : H3 → T3) (y : H3) : pot V y = -(1 / (4 * π)) * ∫ x, kf (ch x) * div V (y * x) ∂vol := by
  rw [pot, ← integral_mul_left_eq_self _ y, ← integral_const_mul]
  refine integral_congr_ae ((ae_ne 1).mono fun x hx => ?_)
  beta_reduce
  rw [dist_mul, kf_eq hx]
  ring

end QOU.FluidDynamics.H3
