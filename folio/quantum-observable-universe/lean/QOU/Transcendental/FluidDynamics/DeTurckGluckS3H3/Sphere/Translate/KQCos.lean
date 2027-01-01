import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `kQ_cos`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `kQ_cos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3}

/-- `Q = (s c + π - α)/s³`. -/
lemma kQ_cos {α : ℝ} (h0 : 0 < α) (h1 : α < π) : kQ (cos α) = (sin α * cos α + (π - α)) / sin α ^ 3 := by
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  have e := sin_sq_add_cos_sq α
  rw [kQ, kP_cos h0 h1, kJ_cos h0 h1]
  field_simp
  linear_combination (π - α) * e

end QOU.FluidDynamics.S3
