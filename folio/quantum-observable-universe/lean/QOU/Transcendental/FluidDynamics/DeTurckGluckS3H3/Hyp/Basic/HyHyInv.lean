import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.HyInvMem
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.SubPosHy

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `hy_hyInv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `hy_hyInv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hy_hyInv (Y : T3) : hy (ofPos (hyInv Y)) = Y := by
  have h := sub_pos_hy Y
  have h1 : √(1 + ‖Y‖ ^ 2) ^ 2 = 1 + (Y 0 ^ 2 + Y 1 ^ 2 + Y 2 ^ 2) := by
    rw [sq_sqrt (by positivity), EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]; simp
  have hm : 0 < hyInv Y 2 := hyInv_mem Y
  rw [ofPos, dif_pos hm]
  have e0 : hyInv Y 0 = (√(1 + ‖Y‖ ^ 2) - Y 2)⁻¹ * Y 0 := by simp [hyInv]
  have e1 : hyInv Y 1 = (√(1 + ‖Y‖ ^ 2) - Y 2)⁻¹ * Y 1 := by simp [hyInv]
  have e2 : hyInv Y 2 = (√(1 + ‖Y‖ ^ 2) - Y 2)⁻¹ := by simp [hyInv]
  have h' := h.ne'
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [hy, e0, e1, e2]
  · field_simp
  · field_simp
  · field_simp
    generalize √(1 + ‖Y‖ ^ 2) = c at *
    linear_combination h1 * (-1)

end QOU.FluidDynamics.H3
