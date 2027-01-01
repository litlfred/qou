import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.ReEqCos

/-!
# Integrability of the kernels on the 3-sphere: `norm_im`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

Archimedean step: T3 `norm_im`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open QOU.Core
open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma norm_im (z : S3) : ‖im z‖ = sin (dist z 1) := by
  refine (pow_left_inj₀ (norm_nonneg _) (sin_nonneg_of_nonneg_of_le_pi dist_nonneg (dist_le_pi z 1)) two_ne_zero).1 ?_
  rw [norm_im_sq, re_eq_cos, ← sin_sq]

end QOU.FluidDynamics.S3
