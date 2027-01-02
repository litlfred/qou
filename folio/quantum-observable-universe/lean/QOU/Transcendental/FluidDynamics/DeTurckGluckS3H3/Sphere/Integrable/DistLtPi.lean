import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.Defs

/-!
# Integrability of the kernels on the 3-sphere: `dist_lt_pi`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

Archimedean step: T3 `dist_lt_pi`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open QOU.Core
open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma dist_lt_pi {z : S3} (h : z ≠ opp) : dist z 1 < π := lt_of_le_of_ne (dist_le_pi z 1) fun e => h (S3.ext (by
  have h1 := cos_dist 1 z
  rw [dist_comm, e, cos_pi] at h1
  exact (inner_eq_neg_one_iff 1 z).1 h1.symm))

end QOU.FluidDynamics.S3
