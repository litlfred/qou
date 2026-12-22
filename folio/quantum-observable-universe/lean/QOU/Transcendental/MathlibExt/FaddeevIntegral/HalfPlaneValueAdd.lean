/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq

/-!
# The shift equation in the right half plane

Archimedean step: T3 `halfPlaneValue_add`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- The shift equation in the right half plane. -/
theorem halfPlaneValue_add (hb : 0 < b.re) (h0 : 0 < w.re) : halfPlaneValue b (w + b) = (1 - expMul b w) * halfPlaneValue b w := by
  have hV := inStripAfter_ceil hb h0
  rw [halfPlaneValue_eq hb h0 hV]
  generalize ⌈w.re / b.re⌉₊ - 1 = n at hV
  have hV' : InStripAfter (n + 1) b (w + b) := by
    unfold InStripAfter at *; rw [add_re]; push_cast; constructor <;> linarith [hV.1, hV.2]
  rw [halfPlaneValue_eq hb (by rw [add_re]; linarith) hV']
  unfold shiftRight
  rw [Finset.prod_range_succ']
  have e1 : w + b - (n + 1 : ℕ) * b = w - n * b := by push_cast; ring
  have e2 : w + b - ((0 : ℕ) + 1) * b = w := by push_cast; ring
  have e3 : ∀ j : ℕ, w + b - ((j + 1 : ℕ) + 1) * b = w - (j + 1) * b := fun j => by push_cast; ring
  rw [e1, e2]; simp_rw [e3]; ring

end Complex.Faddeev
