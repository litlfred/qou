import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.NormSq4

/-!
# The 3-sphere as the group of unit quaternions: `norm_qm`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group`.

Archimedean step: T2 `norm_qm`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open scoped Pointwise

namespace QOU.FluidDynamics.S3

lemma norm_qm (a b : E4) : ‖qm a b‖ = ‖a‖ * ‖b‖ := by
  refine (pow_left_inj₀ (norm_nonneg _) (by positivity) two_ne_zero).1 ?_
  rw [mul_pow, norm_sq4, norm_sq4, norm_sq4]; simp [qm]; ring

end QOU.FluidDynamics.S3
