import QOU.Transcendental.MathlibExt.SelectionBound.MenuMinProbGe
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
# `SelectionBound`, step 3 of 3: `selection_needs_small_Np`

Split from `QOU.Transcendental.MathlibExt.SelectionBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 selection_needs_small_Np
-/


namespace SelectionBound


/-- The contrapositive, in the form a reviewer wants: to make a best-of-`N`
result surprising at level `α` — i.e. to force the chance of getting it by
selection below `α` — the per-candidate probability must satisfy
`N · p ≤ -log α`. With `N = 81` and `α = 0.05` that is `p ≤ 0.037`: each
individual candidate must already have been a 3.7 % shot. -/
theorem selection_needs_small_Np {N : ℕ} {p α : ℝ} (hp1 : p ≤ 1)
    (h : 1 - (1 - p) ^ N < α) :
    Real.exp (-(N * p)) > 1 - α := by
  have := pow_one_sub_le_exp N hp1
  have hlt : (1 - p) ^ N > 1 - α := by linarith
  linarith


end SelectionBound
