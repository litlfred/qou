import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.MulV
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Structure5

/-!
# The 3-sphere as the group of unit quaternions: `flows`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group`.

Archimedean step: T2 `flows`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open scoped Pointwise

namespace QOU.FluidDynamics.S3

lemma flows : Flows flow where
  add a s t := S3.ext (by
    rw [mul_v]; ext i
    fin_cases a <;> fin_cases i <;> simp [flow, qm, cos_add, sin_add] <;> ring)
  cont a := isEmbedding_v.continuous_iff.2
    ((PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases a <;> fin_cases i <;> simp [flow] <;> fun_prop))

end QOU.FluidDynamics.S3
