import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.InnerMul

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `dist_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `dist_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma dist_mul (y z : S3) : dist (y * z) y = dist z 1 := by
  rw [dist_eq_arccos_re z, dist_eq_arccos_inner, inner_mul] where
  dist_eq_arccos_inner (x y : S3) : dist x y = arccos (inner ℝ x.v y.v) := by
    rw [← cos_dist, arccos_cos dist_nonneg (dist_le_pi x y)]
  dist_eq_arccos_re (z : S3) : dist z 1 = arccos (re z) := by
    rw [re_eq_cos, arccos_cos dist_nonneg (dist_le_pi z 1)]

end QOU.FluidDynamics.S3
