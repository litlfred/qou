/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ShiftRightSucc

/-!
# All admissible numbers of steps to the right give the same value

Archimedean step: T3 `shiftRight_eq`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- All admissible numbers of steps to the right give the same value. -/
theorem shiftRight_eq (hb : 0 < b.re) {n m : ℕ} (h : InStripAfter n b w) (h' : InStripAfter m b w) : shiftRight n b w = shiftRight m b w := by
  wlog hnm : n ≤ m generalizing n m
  · exact (this h' h (le_of_not_ge hnm)).symm
  induction m, hnm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    have h1 : InStripAfter m b w := by
      refine ⟨by have := h'.1; push_cast at this; linarith, ?_⟩
      have h2 : (n:ℝ) ≤ m := by exact_mod_cast hm
      have := h.2; nlinarith
    rw [ih h1, shiftRight_succ hb h1 h']

end Complex.Faddeev
