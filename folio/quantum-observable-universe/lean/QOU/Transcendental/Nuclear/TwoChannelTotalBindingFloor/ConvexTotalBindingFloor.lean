import QOU.Transcendental.Nuclear.TwoChannelTotalBindingFloor.TOddRescalingPreservesTotal
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.TwoChannelTotalBindingFloor

/-!
# `TwoChannelTotalBindingFloor`, step 3 of 5: `convex_total_binding_floor`

Split from `QOU.Transcendental.Nuclear.TwoChannelTotalBindingFloor` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 convex_total_binding_floor
-/


namespace QOU.QBeta

open Real


/-- **The floor.** For any convex pair of channel scalars and any positive
energy scale, the total binding is at least `α·log 4`.

This is where `μ₊ + μ₋ = 1` (`InterfaceScalar.mu_sum_eq_one`) does the work: it
is not merely "both channels bind" (which follows from `μ_T < 1` alone) but a
*quantitative lower bound on their sum*, which is what makes the comparison with
nature decisive rather than qualitative. -/
theorem convex_total_binding_floor {α μp μm : ℝ}
    (hα : 0 < α) (hp : 0 < μp) (hm : 0 < μm) (hsum : μp + μm = 1) :
    α * Real.log 4 ≤ (-α * Real.log μp) + (-α * Real.log μm) :=
  total_binding_floor_of_prod_le_quarter hα hp hm (convex_pair_prod_le_quarter hsum)


end QOU.QBeta
