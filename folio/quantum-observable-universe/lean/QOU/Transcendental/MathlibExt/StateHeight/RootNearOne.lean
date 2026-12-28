import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Order.IntermediateValue

/-!
# A continuous square root near one

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 root_near_one
-/

set_option autoImplicit false

namespace Complex.StateHeight

open Set Filter Topology

/-- A continuous function `r` on `ℝ` with `r(0) = 1` and `|r² − 1| ≤ η < 1` between `0` and `y` has `|r(y) − 1| ≤ η`. -/
theorem root_near_one {r : ℝ → ℂ} (hr : Continuous r) (h0 : r 0 = 1) {η : ℝ} (hη : η < 1) {y : ℝ}
    (h : ∀ x ∈ uIcc 0 y, ‖r x ^ 2 - 1‖ ≤ η) : ‖r y - 1‖ ≤ η := by
  have ne : ∀ x ∈ uIcc 0 y, (r x).re ≠ 0 := fun x hx e => by
    have k := (abs_re_le_norm _).trans (h x hx)
    rw [sub_re, one_re, sq, mul_re, e] at k
    have := neg_le_abs (0 * 0 - (r x).im * (r x).im - 1)
    nlinarith [mul_self_nonneg (r x).im]
  have pos : 0 < (r y).re := by
    by_contra hn
    have c : ContinuousOn (fun x => (r x).re) (uIcc 0 y) := (continuous_re.comp hr).continuousOn
    have m : (0 : ℝ) ∈ uIcc ((fun x => (r x).re) 0) ((fun x => (r x).re) y) := by
      simp only [h0, one_re]
      exact mem_uIcc.2 (Or.inr ⟨not_lt.1 hn, zero_le_one⟩)
    obtain ⟨x, hx, e⟩ := intermediate_value_uIcc c m
    exact ne x hx e
  have one : 1 ≤ ‖r y + 1‖ := by
    refine le_trans ?_ (re_le_norm _)
    rw [add_re, one_re]; linarith
  calc ‖r y - 1‖ = ‖r y - 1‖ * 1 := (mul_one _).symm
    _ ≤ ‖r y - 1‖ * ‖r y + 1‖ := by gcongr
    _ = ‖r y ^ 2 - 1‖ := by rw [← norm_mul]; congr 1; ring
    _ ≤ η := h y right_mem_uIcc

end Complex.StateHeight
