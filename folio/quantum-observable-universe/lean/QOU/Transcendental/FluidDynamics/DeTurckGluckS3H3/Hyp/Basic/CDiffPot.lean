import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.CDiffClm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.PotFun

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `pot`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `pot`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

lemma CDiff.pot (h : CDiff 1 V) (hs : HasCompactSupport V) : CDiff 1 (pot V) := by
  rw [pot_fun h hs]
  exact (h.conv locallyIntegrable_dotL hs).clm (-(1 / (4 * π)) • ContinuousLinearMap.id ℝ ℝ)

end QOU.FluidDynamics.H3
