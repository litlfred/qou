/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreCoefficients
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Module.Basic

set_option autoImplicit false

/-!
# Sums of the coefficients of `(1 - x) ^ (-1/2)` on the unit circle

Summation by parts for a decreasing sequence, and the limit of `∑ √(2m+1) g (m - k) g k w ^ k`.
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

/-- **Abel summation.** For decreasing nonnegative `a` on `[K, N]` and `‖w‖ ≤ 1`. -/
theorem abel_aux {a : ℕ → ℝ} {w : ℂ} (hw : ‖w‖ ≤ 1) {K N : ℕ} (hKN : K ≤ N)
    (ha : ∀ k, K ≤ k → k < N → a (k + 1) ≤ a k) (hK : 0 ≤ a K) :
    ‖(1 - w) * ∑ k ∈ Ico K (N + 1), (a k : ℂ) * w ^ k + a N * w ^ (N + 1)‖ ≤ 2 * a K - a N := by
  induction N, hKN using Nat.le_induction with
  | base =>
    rw [Nat.Ico_succ_singleton, sum_singleton,
      show (1 - w) * ((a K : ℂ) * w ^ K) + a K * w ^ (K + 1) = a K * w ^ K by ring, norm_mul, norm_pow,
      Complex.norm_real, Real.norm_of_nonneg hK]
    have := pow_le_one₀ (n := K) (norm_nonneg w) hw
    nlinarith
  | succ N hKN ih =>
    have ih := ih fun k h1 h2 => ha k h1 (by omega)
    have h := ha N hKN (by omega)
    rw [Finset.sum_Ico_succ_top (by omega),
      show (1 - w) * (∑ k ∈ Ico K (N + 1), (a k : ℂ) * w ^ k + a (N + 1) * w ^ (N + 1)) + a (N + 1) * w ^ (N + 1 + 1) =
        ((1 - w) * ∑ k ∈ Ico K (N + 1), (a k : ℂ) * w ^ k + a N * w ^ (N + 1)) +
          ((a (N + 1) - a N : ℝ) : ℂ) * w ^ (N + 1) by push_cast; ring]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonpos (by linarith)]
    have := pow_le_one₀ (n := N + 1) (norm_nonneg w) hw
    nlinarith

end

end MathlibExt.LegendreSum
