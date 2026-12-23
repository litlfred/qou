import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Intervals

/-!
# Directions around a point do not lie in an open half-plane

If the angles between consecutive directions are less than `π` and add up to `2π`, then no open
half-plane contains all directions. The proof uses the closed polygon whose sides have these
directions and touch the unit circle.

Archimedean step: T3 exists_nonneg_direction
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open Real

/-- One side of the polygon. -/
private theorem tan_half_mul (x y S : ℝ) {p : ℝ} (h0 : 0 < p) (h1 : p < π) :
    tan (p / 2) * ((x * cos S - y * sin S) + (x * cos (S + p) - y * sin (S + p))) =
      (x * sin (S + p) + y * cos (S + p)) - (x * sin S + y * cos S) := by
  have hc : cos (p / 2) ≠ 0 := (cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩).ne'
  have e : p = 2 * (p / 2) := by ring
  have hs := sin_sq_add_cos_sq (p / 2)
  rw [cos_add, sin_add, tan_eq_sin_div_cos]
  generalize sin S = s at *
  generalize cos S = c at *
  rw [show sin p = 2 * sin (p / 2) * cos (p / 2) by rw [← sin_two_mul]; congr 1,
    show cos p = 2 * cos (p / 2) ^ 2 - 1 by rw [← cos_two_mul]; congr 1]
  generalize sin (p / 2) = u at *
  generalize cos (p / 2) = v at *
  field_simp
  linear_combination (-2 * v * (x * s + y * c)) * hs

/-- **Some direction makes an angle of at most `π / 2` with `(x, -y)`.** -/
theorem exists_nonneg_direction (x y : ℝ) (p : ℕ → ℝ) (N : ℕ) (h0 : ∀ j, 0 < p j)
    (h1 : ∀ j, p j < π) (hs : ∑ j ∈ Finset.range N, p j = 2 * π) :
    ∃ j < N, 0 ≤ x * cos (∑ i ∈ Finset.range j, p i) - y * sin (∑ i ∈ Finset.range j, p i) := by
  by_contra! h
  have hN : 0 < N := by
    rcases Nat.eq_zero_or_pos N with rfl | h
    · simp at hs
    · exact h
  have hx := h 0 hN
  simp only [Finset.range_zero, Finset.sum_empty, cos_zero, sin_zero] at hx
  have h' : ∀ j ≤ N,
      x * cos (∑ i ∈ Finset.range j, p i) - y * sin (∑ i ∈ Finset.range j, p i) < 0 := by
    intro j hj
    rcases hj.lt_or_eq with hj | rfl
    · exact h j hj
    · rw [hs, cos_two_pi, sin_two_pi]
      exact hx
  have t := Finset.sum_range_sub (fun j => x * sin (∑ i ∈ Finset.range j, p i) +
    y * cos (∑ i ∈ Finset.range j, p i)) N
  simp only [Finset.sum_range_succ] at t
  rw [hs, cos_two_pi, sin_two_pi] at t
  simp only [← tan_half_mul x y _ (h0 _) (h1 _), Finset.range_zero, Finset.sum_empty, cos_zero,
    sin_zero, sub_self] at t
  refine (Finset.sum_neg (fun j hj => ?_) ⟨0, Finset.mem_range.2 hN⟩).ne t
  have hj := Finset.mem_range.1 hj
  have a := h' j hj.le
  have b := h' (j + 1) hj
  rw [Finset.sum_range_succ] at b
  exact mul_neg_of_pos_of_neg (tan_pos_of_pos_of_lt_pi_div_two (by linarith [h0 j])
    (by linarith [h1 j])) (by linarith)

end QOU.HyperbolicVolume.Angled
