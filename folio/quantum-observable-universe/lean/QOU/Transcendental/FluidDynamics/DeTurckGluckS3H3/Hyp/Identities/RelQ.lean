import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs

/-!
# The pointwise identities for the kernel in hyperbolic space: `rel_q`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `rel_q`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {x : H3} (hx : x ≠ 1)

include hx

lemma rel_q : kq' (ch x) * (ch x ^ 2 - 1) = -(3 * ch x * kq (ch x)) := by
  have := one_lt_ch hx
  rw [kq', div_mul_cancel₀ _ (by nlinarith)]

end QOU.FluidDynamics.H3
