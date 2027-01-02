import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.CuOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs

/-!
# Cutoff functions at the identity of hyperbolic space: `hasCompactSupport_cu'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `hasCompactSupport_cu'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasCompactSupport_cu' (n : ℕ) : HasCompactSupport fun x => cu' n (ch x) := by
  refine HasCompactSupport.intro (isCompact_ch_le (1 + 2 / ((n : ℝ) + 1))) fun x hx => (cu_one n ?_).2
  have : 1 + 2 / ((n : ℝ) + 1) < ch x := not_le.1 hx
  linarith

end QOU.FluidDynamics.H3
