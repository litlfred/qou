import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.Defs

/-!
# The kernels on the 3-sphere as functions of the cosine of the distance: `kP_cos`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel`.

Archimedean step: T2 `kP_cos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§4–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.Core

namespace QOU.FluidDynamics.S3

lemma kP_cos {α : ℝ} (h0 : 0 < α) (h1 : α < π) : kP (cos α) = (sin α + (π - α) * cos α) / sin α ^ 3 := by
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  have := integral_quad_sq h0 h1
  rw [kP, show kInt 1 (cos α) = _ from (by simpa [kInt, den] using this)]
  field_simp

end QOU.FluidDynamics.S3
