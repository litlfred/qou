/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAdd

/-!
# More steps to the left give the same value while no factor vanishes

Archimedean step: T3 `shiftLeft_eq`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- More steps to the left give the same value while no factor vanishes. -/
theorem shiftLeft_eq (hb : 0 < b.re) {n m : ℕ} (hnm : n ≤ m) (h : 0 < (w + n * b).re)
    (hne : ∀ j < m, 1 - expMul b (w + j * b) ≠ 0) : shiftLeft m b w = shiftLeft n b w := by
  induction m, hnm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    rw [← ih fun j hj => hne j (by omega)]
    have h2 : (n:ℝ) ≤ m := by exact_mod_cast hm
    have h3 : 0 < (w + m * b).re := by simp at h ⊢; nlinarith
    unfold shiftLeft
    have e : w + (m + 1 : ℕ) * b = w + m * b + b := by push_cast; ring
    rw [e, halfPlaneValue_add hb h3, Finset.prod_range_succ, mul_comm (∏ j ∈ Finset.range m, _),
      mul_div_mul_left _ _ (hne m (by omega))]

end Complex.Faddeev
