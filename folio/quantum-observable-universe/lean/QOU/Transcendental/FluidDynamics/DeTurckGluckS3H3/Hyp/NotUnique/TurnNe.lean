import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs

/-!
# The four properties do not determine the operator on `H³`: `turn_ne`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `turn_ne`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma turn_ne : turnField (flow 0 (1 / 100)) ≠ 0 := fun h => by
  have h1 := congrArg (fun v : T3 => v 1) h
  have h2 : hy (flow 0 (1 / 100)) 0 = 1 / 100 := by simp [hy, flow]
  have h3 : ch (flow 0 (1 / 100)) = 1 + 1 / 20000 := by rw [ch_eq]; simp [flow]; norm_num
  have h4 : 0 < bu (flow 0 (1 / 100)) := smoothTransition.pos_of_pos (by rw [h3]; norm_num)
  have h5 : bu (flow 0 (1 / 100)) * hy (flow 0 (1 / 100)) 0 = 0 := h1
  rw [h2] at h5
  nlinarith

end QOU.FluidDynamics.H3
