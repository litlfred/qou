import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs

/-!
# Cutoff functions at the identity of hyperbolic space: `flux_pos`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `flux_pos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma flux_pos {x : H3} (h : x ≠ 1) : 0 < flux x := by
  have h1 := kq_pos h
  have h2 := one_lt_ch h
  have h3 : 0 < ch x ^ 2 - 1 := by nlinarith
  have := pi_pos
  unfold flux; positivity

end QOU.FluidDynamics.H3
