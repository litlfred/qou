import QOU.Transcendental.Nuclear.TwoChannelTotalBindingFloor.NoTOddRescalingReachesTarget
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.TwoChannelTotalBindingFloor

/-!
# `TwoChannelTotalBindingFloor`, step 5 of 5: `reaching_target_forces_over_unit_sum`

Split from `QOU.Transcendental.Nuclear.TwoChannelTotalBindingFloor` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reaching_target_forces_over_unit_sum
-/


namespace QOU.QBeta

open Real


/-- **The obvious escape is closed, and closed in the opposite direction.**

The natural repair to reach for is "the two isospin channels carry only a
fraction `s < 1` of the trace normalisation — a spin or spatial factor the
colour-only fibre lacks — so the floor drops." **It does not drop; it rises.**

Under `μ₊ + μ₋ = s` the AM–GM cap is `μ₊μ₋ ≤ s²/4`, which *shrinks* with `s`, so
a smaller normalisation makes the product smaller and hence the total binding
*larger*. Reaching any target below `α·log 4` therefore forces `1 < s`: the two
channels would have to carry **more** weight than the whole trace.

For a spectral projector decomposition of a single normalised trace that is not
available (`s ≤ 1` by construction — `InterfaceScalar.mu_sum_eq_one` has `s = 1`
exactly). So this closes the sub-normalisation route rather than opening it: at
the substrate target the requirement is `s ≥ 1.547`.

Recorded because the wrong direction is the intuitive one, and an earlier
revision of the companion probe asserted it. -/
theorem reaching_target_forces_over_unit_sum {α μp μm s target : ℝ}
    (hα : 0 < α) (hp : 0 < μp) (hm : 0 < μm) (hs : μp + μm = s)
    (hlt : target < α * Real.log 4)
    (hreach : (-α * Real.log μp) + (-α * Real.log μm) ≤ target) :
    1 < s := by
  by_contra hcon
  push_neg at hcon
  have hsum : μp + μm ≤ 1 := by rw [hs]; exact hcon
  have h4 := prod_le_quarter_of_sum_le_one hp hm hsum
  have := total_binding_floor_of_prod_le_quarter hα hp hm (by linarith)
  linarith


end QOU.QBeta
