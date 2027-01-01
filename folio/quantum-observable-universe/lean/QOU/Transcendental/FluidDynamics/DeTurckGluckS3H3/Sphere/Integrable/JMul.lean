import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.DistLtPi
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.NormIm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.ReEqCos

/-!
# Integrability of the kernels on the 3-sphere: `J_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

Archimedean step: T3 `J_mul`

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

/-- `J ‖Z‖ ≤ π`. -/
lemma J_mul (hz' : z ≠ opp) : kJ (re z) * ‖im z‖ ≤ π := by
  have h0 := dist_pos.2 hz
  have h1 := dist_lt_pi hz'
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  rw [re_eq_cos, norm_im, kJ_cos h0 h1, mul_assoc, inv_mul_cancel₀ hs, mul_one]
  linarith

end QOU.FluidDynamics.S3
