import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.CDiffBS
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.CDiffPot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.CurlSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.GradSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.PotFun

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `maxwell`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `maxwell`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- **Maxwell's equation.** -/
theorem maxwell (h : CDiff 1 V) (hs : HasCompactSupport V) (y : H3) : curl (BS V) y = V y - grad (pot V) y := by
  have hp := pi_ne_zero
  have := sum_maxwell h hs y
  rw [BS_eq, curl_smul (h.conv locallyIntegrable_kerL hs), pot_fun h hs, grad_smul (h.conv locallyIntegrable_dotL hs),
    sub_eq_iff_eq_add.1 this, smul_add, smul_smul, one_div_mul_cancel (by positivity), one_smul]
  module

end QOU.FluidDynamics.H3
