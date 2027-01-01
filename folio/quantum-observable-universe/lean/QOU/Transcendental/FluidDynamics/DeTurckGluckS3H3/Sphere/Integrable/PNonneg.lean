import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.Defs

/-!
# Integrability of the kernels on the 3-sphere: `P_nonneg`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

Archimedean step: T3 `P_nonneg`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open QOU.Core
open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3} (hz : z ≠ 1)

include hz

lemma P_nonneg : 0 ≤ kP (re z) := by
  unfold kP kInt
  refine mul_nonneg two_pos.le (intervalIntegral.integral_nonneg zero_le_one fun ρ hρ => ?_)
  have : 0 < den (re z) ρ := ConeQuadraticBounds.pos (re_lt hz) hρ.1 hρ.2
  have := mul_nonneg hρ.1 (sub_nonneg.2 hρ.2)
  positivity

end QOU.FluidDynamics.S3
