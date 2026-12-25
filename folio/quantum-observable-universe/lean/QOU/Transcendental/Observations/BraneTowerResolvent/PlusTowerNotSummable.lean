import QOU.Transcendental.Observations.BraneTowerResolvent
import Mathlib.Tactic
import QOU.Core.BraneTowerResolvent

/-!
# `BraneTowerResolvent`, step 2 of 2: `plusTower_not_summable`

Split from `QOU.Transcendental.Observations.BraneTowerResolvent` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 plusTower_not_summable
-/


namespace QOU.Observations.BraneTowerResolvent


/-- With all-plus signs the tower on a mode with `x ≥ 1` does not converge. -/
theorem plusTower_not_summable (x : ℝ) (hx : 1 ≤ x) :
    ¬ Summable (fun n : ℕ => x ^ n) := by
  rw [summable_geometric_iff_norm_lt_one, Real.norm_eq_abs, abs_of_nonneg (by linarith)]
  linarith


end QOU.Observations.BraneTowerResolvent
