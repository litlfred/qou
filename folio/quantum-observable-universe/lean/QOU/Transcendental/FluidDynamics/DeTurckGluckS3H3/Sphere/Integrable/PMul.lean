import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.JMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.NormImLe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.OneLeJ

/-!
# Integrability of the kernels on the 3-sphere: `P_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

Archimedean step: T3 `P_mul`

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

/-- `P ‖Z‖³ ≤ π + 1`. -/
lemma P_mul (hz' : z ≠ opp) : kP (re z) * ‖im z‖ * ‖im z‖ ^ 2 ≤ π + 1 := by
  have h1 := rel_p hz
  have h2 := J_mul hz hz'
  have h3 := norm_im_le z
  have h4 := norm_nonneg (im z)
  have h5 := one_le_J hz
  have h6 := re_le z
  rw [mul_right_comm, norm_im_sq, h1, add_mul, mul_assoc, one_mul]
  have : re z * (kJ (re z) * ‖im z‖) ≤ 1 * (kJ (re z) * ‖im z‖) := mul_le_mul_of_nonneg_right h6 (by positivity)
  linarith

end QOU.FluidDynamics.S3
