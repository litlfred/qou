import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.Defs

/-!
# Integrability of the kernels on the 3-sphere: `norm_im_le`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

Archimedean step: T3 `norm_im_le`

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

omit hz in
lemma norm_im_le (z : S3) : ‖im z‖ ≤ 1 := by
  have := norm_im_sq z
  nlinarith [norm_nonneg (im z), sq_nonneg (re z)]

end QOU.FluidDynamics.S3
