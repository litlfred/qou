import QOU.Transcendental.MathlibExt.SelectionBound
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
# `SelectionBound`, step 2 of 3: `menu_min_prob_ge`

Split from `QOU.Transcendental.MathlibExt.SelectionBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 menu_min_prob_ge
-/


namespace SelectionBound


/-- **A menu minimum is expected, not surprising.** With `N` independent
candidates each landing inside the tolerance with probability `p`, the chance
that the best of them does is at least `1 - exp(-N p)`. -/
theorem menu_min_prob_ge (N : ℕ) {p : ℝ} (hp1 : p ≤ 1) :
    1 - Real.exp (-(N * p)) ≤ 1 - (1 - p) ^ N := by
  have := pow_one_sub_le_exp N hp1
  linarith


end SelectionBound
