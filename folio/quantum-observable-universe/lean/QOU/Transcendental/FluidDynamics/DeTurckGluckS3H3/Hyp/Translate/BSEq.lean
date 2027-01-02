import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.KernelEq

/-!
# The Biot–Savart integral in hyperbolic space as a convolution: `BS_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate`.

Archimedean step: T2 `BS_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- **The Biot–Savart integral is a convolution.** -/
theorem BS_eq (V : H3 → T3) : BS V = fun y => (1 / (4 * π)) • conv kerL V y := funext fun y => by
  change ∫ x in univ, cross (H3.transport y x (V x)) (deriv (DeTurckGluck.kernel .hyperbolic) (dist x y) • gradDist x y) ∂vol = _
  rw [setIntegral_univ, ← integral_mul_left_eq_self _ y, conv, ← integral_smul]
  refine integral_congr_ae ((ae_ne 1).mono fun x hx => ?_)
  beta_reduce
  rw [kerL_apply]
  exact kernel_eq y hx _

end QOU.FluidDynamics.H3
