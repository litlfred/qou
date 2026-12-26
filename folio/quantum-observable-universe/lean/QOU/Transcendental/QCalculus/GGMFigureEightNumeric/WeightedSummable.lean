import Mathlib.Analysis.SpecificLimits.Normed
import QCalculus.GGMFigureEightAllIndices
import QOU.Transcendental.MathlibExt.QEulerSeries.IsUnitOneSubPow

/-!
# The figure-eight series converge with a rate when `sⁿ → 0`

`s` is a unit of a complete normed commutative ring with `sⁿ → 0`, in a field a nonzero `s` with
`‖s‖ < 1`, and `t_{m,n}(s)`, `H_n(s)` are the terms and
the harmonic sums of `QCalculus.GGMFigureEight.AllIndices`. For every integer `m` the series of
`(n+1) ‖t_{m,n}(s)‖` and `(n+1) ‖t_{m,n}(s) H_n(s)‖` converge, by the ratio test: the quotient of
consecutive terms is `-s^{m+n+1}/(1 - s^{n+1})²`, which tends to `0`: the
inverses are bounded by `isUnit_one_sub_pow`. The weight `n+1` gives the rate
`C/(N+1)` for the partial sums.

-- Ref: [garoufalidis-gu-marino2023peacock] eq. (51), §3.1

Archimedean step: T3 summable_weighted_term
-/

set_option autoImplicit false

open Filter Topology QCalculus.GGMFigureEight.AllIndices

namespace QOU.QCalculus.GGMFigureEightNumeric

/-- **Absolute convergence with weights** of `Σ_n t_{m,n}(s)` and `Σ_n t_{m,n}(s) H_n(s)` for
`sⁿ → 0`. -/
theorem summable_weighted_term {A : Type*} [NormedCommRing A] [CompleteSpace A] (s : Aˣ) (hs : Tendsto (fun n : ℕ => (s : A) ^ n) atTop (𝓝 0))
    (m : ℤ) :
    Summable (fun n : ℕ => ((n : ℝ) + 1) * ‖term s m n‖) ∧
      Summable fun n : ℕ => ((n : ℝ) + 1) * ‖term s m n * harm s n‖ := by
  obtain ⟨-, K, hK, hinv⟩ := MathlibExt.QEulerSeries.isUnit_one_sub_pow hs
  obtain ⟨B, hB⟩ := hs.norm.bddAbove_range
  have hB' : ∀ n : ℕ, ‖(s : A) ^ n‖ ≤ B := fun n => hB ⟨n, rfl⟩
  have hB0 : 0 ≤ B := (norm_nonneg _).trans (hB' 0)
  set c := ‖((s ^ (m + 1) : Aˣ) : A)‖ with hc
  have hc0 : 0 ≤ c := norm_nonneg _
  set D := (‖(1 : A)‖ + B) * K with hD
  have hD0 : 0 ≤ D := by positivity
  -- the ratio of consecutive terms
  have hstep : ∀ n : ℕ, ‖term s m (n + 1)‖ ≤ c * K ^ 2 * ‖(s : A) ^ n‖ * ‖term s m n‖ := by
    intro n
    have hch : (n + 1 + 1).choose 2 = (n + 1).choose 2 + (n + 1) := by
      rw [Nat.choose_succ_succ' (n + 1) 1, Nat.choose_one_right]; ring
    have he : ((s ^ (((n + 1 + 1).choose 2 : ℤ) + m * ((n + 1 : ℕ) : ℤ)) : Aˣ) : A) =
        ((s ^ (((n + 1).choose 2 : ℤ) + m * n) : Aˣ) : A) * ((s ^ (m + 1) : Aˣ) : A) *
          (s : A) ^ n := by
      rw [show (s : A) ^ n = ((s ^ (n : ℤ) : Aˣ) : A) by rw [zpow_natCast]; push_cast; rfl,
        ← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add, hch]
      congr 2
      push_cast
      ring
    have e : term s m (n + 1) = -(((s ^ (m + 1) : Aˣ) : A) *
        Ring.inverse (1 - (s : A) ^ (n + 1)) ^ 2 * (s : A) ^ n * term s m n) := by
      unfold term
      rw [he, Finset.prod_range_succ]
      ring
    rw [e, norm_neg]
    refine (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
    refine (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
    refine (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_left ?_ hc0)
    exact (norm_pow_le' _ two_pos).trans (pow_le_pow_left₀ (norm_nonneg _) (hinv n) 2)
  -- the harmonic sums grow at most linearly
  have hharm : ∀ n : ℕ, ‖harm s n‖ ≤ n * D := fun n => by
    refine (norm_sum_le _ _).trans ?_
    refine (Finset.sum_le_sum (g := fun _ => D) fun i _ => ?_).trans (by simp)
    refine (norm_mul_le _ _).trans (mul_le_mul ?_ (hinv i) (norm_nonneg _) (by positivity))
    exact (norm_add_le _ _).trans (add_le_add le_rfl (hB' _))
  -- the majorant `(n + 1)² ‖t_{m,n}‖`
  have hmaj : Summable fun n : ℕ => ((n : ℝ) + 1) ^ 2 * ‖term s m n‖ := by
    have hlim : Tendsto (fun n : ℕ => 4 * (c * K ^ 2) * ‖(s : A) ^ n‖) atTop (𝓝 0) := by
      have h := hs.norm.const_mul (4 * (c * K ^ 2))
      rwa [norm_zero, mul_zero] at h
    refine summable_of_ratio_norm_eventually_le (r := 1 / 2) (by norm_num) ?_
    filter_upwards [hlim.eventually (ge_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))] with n hn
    have hn0 : (0 : ℝ) ≤ n := n.cast_nonneg
    have ht := norm_nonneg (term s m n)
    have ht' := norm_nonneg (term s m (n + 1))
    rw [Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity)]
    push_cast
    calc ((n : ℝ) + 1 + 1) ^ 2 * ‖term s m (n + 1)‖
        ≤ (4 * ((n : ℝ) + 1) ^ 2) * (c * K ^ 2 * ‖(s : A) ^ n‖ * ‖term s m n‖) :=
          mul_le_mul (by nlinarith) (hstep n) ht' (by positivity)
      _ = (4 * (c * K ^ 2) * ‖(s : A) ^ n‖) * (((n : ℝ) + 1) ^ 2 * ‖term s m n‖) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hn (by positivity)
  refine ⟨hmaj.of_nonneg_of_le (fun _ => by positivity) fun n => ?_,
    (hmaj.mul_left D).of_nonneg_of_le (fun _ => by positivity) fun n => ?_⟩
  · have hn : (0 : ℝ) ≤ n := n.cast_nonneg
    exact mul_le_mul_of_nonneg_right (by nlinarith) (norm_nonneg _)
  · calc ((n : ℝ) + 1) * ‖term s m n * harm s n‖
        ≤ ((n : ℝ) + 1) * (‖term s m n‖ * ‖harm s n‖) :=
          mul_le_mul_of_nonneg_left (norm_mul_le _ _) (by positivity)
      _ ≤ ((n : ℝ) + 1) * (‖term s m n‖ * (((n : ℝ) + 1) * D)) := by
          refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ((hharm n).trans ?_)
            (norm_nonneg _)) (by positivity)
          exact mul_le_mul_of_nonneg_right (by linarith) hD0
      _ = _ := by ring

end QOU.QCalculus.GGMFigureEightNumeric
