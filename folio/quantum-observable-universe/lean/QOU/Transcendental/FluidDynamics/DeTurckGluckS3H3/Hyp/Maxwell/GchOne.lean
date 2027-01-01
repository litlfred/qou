import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ChOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.HyOne

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `gch_one`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `gch_one`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma gch_one : gch 1 = 0 := by ext i; fin_cases i <;> simp [gch, hy_one, ch_one, one_t]

end QOU.FluidDynamics.H3
