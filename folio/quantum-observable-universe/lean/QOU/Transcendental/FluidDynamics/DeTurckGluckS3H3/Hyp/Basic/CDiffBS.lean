import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.CDiffClm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `BS`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `BS`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

lemma CDiff.BS {n : ℕ∞} (h : CDiff n V) (hs : HasCompactSupport V) : CDiff n (BS V) := by
  rw [BS_eq]; exact (h.conv locallyIntegrable_kerL hs).clm ((1 / (4 * π)) • ContinuousLinearMap.id ℝ T3)

end QOU.FluidDynamics.H3
