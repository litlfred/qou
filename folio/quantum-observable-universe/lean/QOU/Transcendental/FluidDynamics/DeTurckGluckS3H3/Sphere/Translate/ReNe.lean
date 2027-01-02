import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.InnerMul

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `re_ne`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `re_ne`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma re_ne {z : S3} (h : z ≠ opp) : re z ≠ -1 := fun e => h (S3.ext (by
  refine (inner_eq_neg_one_iff 1 z).1 ?_
  rw [real_inner_comm]; have := inner_mul 1 z; rw [one_mul] at this; rw [this, e]))

end QOU.FluidDynamics.S3
