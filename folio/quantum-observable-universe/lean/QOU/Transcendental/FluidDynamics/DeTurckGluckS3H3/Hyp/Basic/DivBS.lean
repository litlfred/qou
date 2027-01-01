import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.CDiffBS
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.DivSmul

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `div_BS`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `div_BS`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

lemma div_BS (h : CDiff 1 V) (hs : HasCompactSupport V) (y : H3) : div (BS V) y = 0 := by
  rw [BS_eq, div_smul (h.conv locallyIntegrable_kerL hs), sum_div h hs, mul_zero]

end QOU.FluidDynamics.H3
