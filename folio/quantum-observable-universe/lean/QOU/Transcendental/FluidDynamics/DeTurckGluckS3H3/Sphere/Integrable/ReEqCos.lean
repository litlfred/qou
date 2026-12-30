import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.Defs

/-!
# Integrability of the kernels on the 3-sphere: `re_eq_cos`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

Archimedean step: T3 `re_eq_cos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open QOU.Core
open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma re_eq_cos (z : S3) : re z = cos (dist z 1) := by
  rw [cos_dist, inner_eq_re z] where
  inner_eq_re (z : S3) : inner ℝ z.v (1 : S3).v = re z := by
    rw [one_v, PiLp.inner_apply, Fin.sum_univ_four]; simp [re]

end QOU.FluidDynamics.S3
