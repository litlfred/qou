import QOU.Transcendental.MathlibExt.Tauberian.WindowSum
import Mathlib.Analysis.Fourier.FourierTransform
import Mathlib.NumberTheory.LSeries.Convergence

/-!
# The smoothed sum is bounded by the window

If the weight is bounded by `K`, and is at most `0` outside of `(-D, D)`, the smoothed sum is at most `K` times the sum over the window.

Archimedean step: T3 `smoothed_le`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Filter Topology Set

variable {a : ℕ → ℝ} {h : ℝ → ℂ}

/-- The smoothed sum is at most a multiple of the sum over the window. -/
theorem smoothed_le (ha : ∀ n, 0 ≤ a n) {D K δ : ℝ} (hK : 0 < K) (hδ : 0 < δ) (hD : 0 < D)
    (h1 : ∀ u, (𝓕 h u).re ≤ K) (h2 : ∀ u, D ≤ |u| → (𝓕 h u).re ≤ 0) {σ y : ℝ} (hσ : 0 < σ) {S : ℂ}
    (hS : HasSum (fun n : ℕ => LSeries.term (fun n => (a n : ℂ)) (1 + σ) n * 𝓕 h (D / δ * (Real.log n - y))) S) :
    S.re ≤ K * windowSum a δ y := by
  have h3 := hasSum_re hS
  set W := (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter (fun n : ℕ => |Real.log n - y| < δ) with hW
  have h4 : HasSum (fun n : ℕ => if n ∈ W then K * (a n / n) else 0) (K * windowSum a δ y) := by
    rw [windowSum, Finset.mul_sum]
    have h5 : HasSum (fun n : ℕ => if n ∈ W then K * (a n / n) else 0)
        (∑ n ∈ W, if n ∈ W then K * (a n / n) else 0) := hasSum_sum_of_ne_finset_zero fun n hn => if_neg hn
    rwa [Finset.sum_congr rfl fun n hn => if_pos hn] at h5
  refine hasSum_le (fun n => ?_) h3 h4
  rcases eq_or_ne n 0 with rfl | hn
  · simp
  have hn0 : (0 : ℝ) < n := Nat.cast_pos.2 (Nat.pos_of_ne_zero hn)
  have h5 : LSeries.term (fun n => (a n : ℂ)) (1 + σ) n = ((a n / (n : ℝ) ^ (1 + σ) : ℝ) : ℂ) := by
    rw [LSeries.term_of_ne_zero hn, ofReal_div, ofReal_cpow hn0.le]; push_cast; rfl
  rw [h5, re_ofReal_mul]
  have h6 : 0 ≤ a n / (n : ℝ) ^ (1 + σ) := div_nonneg (ha n) (Real.rpow_nonneg hn0.le _)
  by_cases hw : |Real.log n - y| < δ
  · rw [if_pos ((mem_window hn).2 hw)]
    have h7 : a n / (n : ℝ) ^ (1 + σ) ≤ a n / n := by
      refine div_le_div_of_nonneg_left (ha n) hn0 ?_
      calc (n : ℝ) = (n : ℝ) ^ (1 : ℝ) := (Real.rpow_one _).symm
        _ ≤ _ := Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast Nat.pos_of_ne_zero hn) (by linarith)
    calc _ ≤ a n / (n : ℝ) ^ (1 + σ) * K := mul_le_mul_of_nonneg_left (h1 _) h6
      _ ≤ a n / n * K := mul_le_mul_of_nonneg_right h7 hK.le
      _ = _ := mul_comm _ _
  · rw [if_neg fun h => hw ((mem_window hn).1 h)]
    refine mul_nonpos_of_nonneg_of_nonpos h6 (h2 _ ?_)
    rw [abs_mul, abs_of_pos (div_pos hD hδ), div_mul_eq_mul_div, le_div_iff₀ hδ]
    exact mul_le_mul_of_nonneg_left (not_lt.1 hw) hD.le

end Tauberian
