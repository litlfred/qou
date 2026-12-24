/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreHalfSum.AbelAux

set_option autoImplicit false

/-!
# Sums of the coefficients of `(1 - x) ^ (-1/2)` on the unit circle: `abel_bound`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

theorem abel_bound {a : ℕ → ℝ} {w : ℂ} (hw : ‖w‖ ≤ 1) (h1 : w ≠ 1) {K N : ℕ}
    (ha : ∀ k, K ≤ k → k + 1 < N → a (k + 1) ≤ a k) (h0 : ∀ k, 0 ≤ a k) :
    ‖∑ k ∈ Ico K N, (a k : ℂ) * w ^ k‖ ≤ 2 * a K / ‖1 - w‖ := by
  have p : 0 < ‖1 - w‖ := norm_pos_iff.2 (sub_ne_zero.2 h1.symm)
  rcases le_or_gt N K with h | h
  · rw [Ico_eq_empty_of_le h, sum_empty, norm_zero]; have := h0 K; positivity
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
  have q := abel_aux hw (show K ≤ n by omega) (fun k h1 h2 => ha k h1 (by omega)) (h0 K)
  rw [le_div_iff₀ p, mul_comm, ← norm_mul]
  have e : (1 - w) * ∑ k ∈ Ico K (n + 1), (a k : ℂ) * w ^ k =
      ((1 - w) * ∑ k ∈ Ico K (n + 1), (a k : ℂ) * w ^ k + a n * w ^ (n + 1)) - a n * w ^ (n + 1) := by ring
  rw [e]
  refine (norm_sub_le _ _).trans ?_
  have r : ‖(a n : ℂ) * w ^ (n + 1)‖ ≤ a n := by
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg (h0 n)]
    exact mul_le_of_le_one_right (h0 n) (pow_le_one₀ (norm_nonneg w) hw)
  linarith

end

end MathlibExt.LegendreSum
