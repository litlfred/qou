import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.CDiffBS
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.CDiffPot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.CurlSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.GradSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.PotFun

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: `maxwell`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

Archimedean step: T3 `maxwell`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {V : S3 → T3}

/-- **Maxwell's equation.** -/
theorem maxwell (h : CDiff 1 V) (y : S3) : curl (BS V) y = V y - grad (pot V) y := by
  have hp := pi_ne_zero
  have := sum_maxwell h y
  rw [BS_eq, curl_smul (h.conv (integrable_kerL 1)), pot_fun h, grad_smul (h.conv integrable_Q), sub_eq_iff_eq_add.1 this, smul_add,
    smul_smul, one_div_mul_cancel (by positivity), one_smul]
  module

end S3

end QOU.FluidDynamics
