import QOU.Transcendental.Nuclear.TwoChannelTotalBindingFloor.ConvexTotalBindingFloor
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.TwoChannelTotalBindingFloor

/-!
# `TwoChannelTotalBindingFloor`, step 4 of 5: `no_t_odd_rescaling_reaches_target`

Split from `QOU.Transcendental.Nuclear.TwoChannelTotalBindingFloor` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_t_odd_rescaling_reaches_target
-/


namespace QOU.QBeta

open Real


/-- **No T-odd rescaling reaches a target below the floor.** Combining the two
previous results: the rescaling cannot change the total, and the total is floored,
so every target strictly below `α·log 4` is unreachable for **every** `t > 0`.

With `α = E₀` the floor is `5.8030 MeV` and nature's two-nucleon total is
`2.1510 MeV`, so this applies to the physical target. The ribbon-twist route is
closed without ever deciding what `f` is. -/
theorem no_t_odd_rescaling_reaches_target {α μp μm t target : ℝ}
    (hα : 0 < α) (hp : 0 < μp) (hm : 0 < μm) (hsum : μp + μm = 1)
    (ht : 0 < t) (hlt : target < α * Real.log 4) :
    target < (-α * Real.log (μp * t)) + (-α * Real.log (μm / t)) := by
  rw [t_odd_rescaling_preserves_total (ne_of_gt hp) (ne_of_gt hm) (ne_of_gt ht)]
  exact lt_of_lt_of_le hlt (convex_total_binding_floor hα hp hm hsum)


end QOU.QBeta
