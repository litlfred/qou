import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousCoord
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `continuous_rot`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `continuous_rot`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

section fields

variable {U W : H3 → T3} (hU : Continuous U) (hW : Continuous W)

include hU

lemma continuous_rot : Continuous fun x => rot x (U x) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h4 := continuous_t
  have u0 := continuous_coord hU 0; have u1 := continuous_coord hU 1; have u2 := continuous_coord hU 2
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> continuity)

end fields

end QOU.FluidDynamics.H3
