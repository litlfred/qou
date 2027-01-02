import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.CompMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.DistMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.InnerMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.ReNe

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `gradDist_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `gradDist_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma gradDist_mul (y : S3) {z : S3} (h : z ≠ opp) : gradDist (y * z) y = -((sin (dist z 1))⁻¹ • im z) := by
  rw [gradDist, if_neg (by rw [inner_mul]; exact re_ne h), dist_mul, map_neg, comp_mul, smul_neg]

end QOU.FluidDynamics.S3
