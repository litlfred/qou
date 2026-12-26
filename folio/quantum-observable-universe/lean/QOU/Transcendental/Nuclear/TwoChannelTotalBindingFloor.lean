import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.TwoChannelTotalBindingFloor

/-!
# The two-nucleon total binding is framing-invariant, and floored at `α·log 4`: the archimedean step

The algebraic part of this module lives in `QOU.Core.TwoChannelTotalBindingFloor` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `total_binding_floor_of_prod_le_quarter` (kept with it, because their statements or proofs are analytic or use it: `t_odd_rescaling_preserves_total`, `convex_total_binding_floor`, `no_t_odd_rescaling_reaches_target`, `reaching_target_forces_over_unit_sum`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 total_binding_floor_of_prod_le_quarter

Archimedean step: T3 `total_binding_floor_of_prod_le_quarter`. The remaining 4 statement(s) of this file are one per module in the `TwoChannelTotalBindingFloor/` chain; import `QOU.Transcendental.Nuclear.TwoChannelTotalBindingFloor.ReachingTargetForcesOverUnitSum` for all of them.

-/

namespace QOU.QBeta

open Real

/-- **The floor, from the product cap alone.** Isolated so that both the
convex case and the sub-unit case share it. -/
theorem total_binding_floor_of_prod_le_quarter {α μp μm : ℝ}
    (hα : 0 < α) (hp : 0 < μp) (hm : 0 < μm) (hprod : μp * μm ≤ 1 / 4) :
    α * Real.log 4 ≤ (-α * Real.log μp) + (-α * Real.log μm) := by
  have hpm : 0 < μp * μm := mul_pos hp hm
  have key : Real.log μp + Real.log μm ≤ -Real.log 4 := by
    have hlog : Real.log (μp * μm) ≤ Real.log (1 / 4) := Real.log_le_log hpm hprod
    rwa [Real.log_mul (ne_of_gt hp) (ne_of_gt hm), one_div, Real.log_inv] at hlog
  nlinarith [mul_le_mul_of_nonneg_left key (le_of_lt hα)]


end QOU.QBeta
