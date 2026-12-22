/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.StripValueAdd

/-!
# One step more or less to the right gives the same value

Archimedean step: T3 `shiftRight_succ`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- One step more or less to the right gives the same value. -/
theorem shiftRight_succ (hb : 0 < b.re) {n : ℕ} (h : InStripAfter n b w) (h' : InStripAfter (n + 1) b w) : shiftRight (n + 1) b w = shiftRight n b w := by
  have e : w - n * b = (w - (n + 1 : ℕ) * b) + b := by push_cast; ring
  have h2 := h'.1
  have h3 := h.2
  push_cast at h2
  unfold shiftRight
  rw [Finset.prod_range_succ, e, stripValue_add hb (by simp; linarith) (by simp; simp at h3; linarith)]
  push_cast; ring

end Complex.Faddeev
