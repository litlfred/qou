import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `sub_pos_hy`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `sub_pos_hy`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma sub_pos_hy (Y : T3) : 0 < √(1 + ‖Y‖ ^ 2) - Y 2 := by
  have h1 : Y 2 ^ 2 ≤ ‖Y‖ ^ 2 := by
    rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]; simp; positivity
  have h2 : √(Y 2 ^ 2) < √(1 + ‖Y‖ ^ 2) := sqrt_lt_sqrt (sq_nonneg _) (by linarith)
  rw [sqrt_sq_eq_abs] at h2
  linarith [le_abs_self (Y 2)]

end QOU.FluidDynamics.H3
