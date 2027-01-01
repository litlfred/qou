import Mathlib.Algebra.BigOperators.Field
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Transcendental.MathlibExt.CyclicPoch.CoefBound
import QOU.Transcendental.MathlibExt.CyclicPoch.Defs
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoSummable

/-!
# `upperLog` for large `N`

Archimedean step: T3 upperLog_asymp
-/

set_option autoImplicit false

namespace MathlibExt.CyclicPoch

open QOU.MathlibExt Complex Finset

/-- **The interpolation for large `N`**: `upperLog z = -(N/2πi) Li₂(x) + log(1 - x)/2 + O(1/N)` with `x = e^{2πiz/N}`, uniformly for
`|x| ≤ r < 1` and `|z| ≤ A N`. Every term of the power series in `x` is estimated by `coef_bound`. -/
theorem upperLog_asymp {r : ℝ} (hr0 : 0 ≤ r) (hr : r < 1) {A : ℝ} (hA : 0 ≤ A) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ N : ℕ, N ≠ 0 → ∀ z : ℂ, ‖cexp (2 * Real.pi * I / N * z)‖ ≤ r → ‖z‖ ≤ A * N →
      ‖upperLog N z - (-(N / (2 * Real.pi * I)) * cLiTwo (cexp (2 * Real.pi * I / N * z)) + log (1 - cexp (2 * Real.pi * I / N * z)) / 2)‖ ≤
        C / N := by
  have hS : Summable fun m : ℕ => ((m + 1 : ℕ) : ℝ) ^ 2 * r ^ (m + 1) :=
    (summable_nat_add_iff (f := fun m : ℕ => (m : ℝ) ^ 2 * r ^ m) 1).2
      (summable_pow_mul_geometric_of_norm_lt_one 2 (by rwa [Real.norm_of_nonneg hr0]))
  refine ⟨(121 + A) * ∑' m : ℕ, ((m + 1 : ℕ) : ℝ) ^ 2 * r ^ (m + 1), mul_nonneg (by positivity) (tsum_nonneg fun m => by positivity),
    fun N hN z hx hz => ?_⟩
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hN
  have hp : IsPrimitiveRoot (cexp (2 * Real.pi * I / N)) N := isPrimitiveRoot_exp N hN
  have hn1 : ‖cexp (2 * Real.pi * I / N)‖ = 1 := hp.norm'_eq_one hN
  set x : ℂ := cexp (2 * Real.pi * I / N * z)
  set ζ : ℂ := cexp (2 * Real.pi * I / N)
  have hQ : ∀ k : ℕ, Q N (z + (k + 1)) = x * ζ ^ (k + 1) := fun k => by
    rw [Q, ← exp_nat_mul, ← exp_add]; congr 1; push_cast; ring
  have hX : ∀ k : ℕ, ‖x * ζ ^ (k + 1)‖ < 1 := fun k => by rw [norm_mul, norm_pow, hn1, one_pow, mul_one]; linarith
  have hlog : ∀ y : ℂ, ‖y‖ < 1 → HasSum (fun m : ℕ => -(y ^ (m + 1) / (m + 1 : ℕ))) (log (1 - y)) := fun y hy => by
    have h := (hasSum_nat_add_iff' (f := fun n : ℕ => y ^ n / (n : ℂ)) 1).2 (hasSum_taylorSeries_neg_log hy)
    simpa using h.neg
  have hli : ∀ y : ℂ, ‖y‖ < 1 → HasSum (fun m : ℕ => y ^ (m + 1) / ((m : ℂ) + 1) ^ 2) (cLiTwo y) := fun y hy => (cLiTwo_summable hy).hasSum
  have hx1 : ‖x‖ < 1 := by linarith
  -- the two series
  have s1 : HasSum (fun m : ℕ => ∑ k ∈ range N, ((z + (k + 1) - N) / N * -((x * ζ ^ (k + 1)) ^ (m + 1) / (m + 1 : ℕ)) +
      (x * ζ ^ (k + 1)) ^ (m + 1) / ((m : ℂ) + 1) ^ 2 / (2 * Real.pi * I))) (upperLog N z) := by
    unfold upperLog
    refine hasSum_sum fun k _ => ?_
    rw [tau, hQ]
    exact ((hlog _ (hX k)).mul_left _).add ((hli _ (hX k)).div_const _)
  have s2 := ((hli x hx1).mul_left (-(N / (2 * Real.pi * I)))).add ((hlog x hx1).div_const 2)
  have s3 := s1.sub s2
  rw [← s3.tsum_eq, mul_div_right_comm, ← tsum_mul_left]
  refine tsum_of_norm_bounded (hS.mul_left ((121 + A) / N)).hasSum fun m => ?_
  -- one term
  have hM0 : ((m + 1 : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 m.succ_ne_zero
  have hMr : (1 : ℝ) ≤ (m + 1 : ℕ) := by exact_mod_cast Nat.succ_pos m
  have cb := coef_bound hN m.succ_ne_zero
  set c := ∑ k ∈ range N, ((k + 1 - N : ℂ) / N) * ζ ^ ((k + 1) * (m + 1)) - N / (2 * Real.pi * I * (m + 1 : ℕ)) - 1 / 2 with hc
  set e := ∑ k ∈ range N, ζ ^ ((k + 1) * (m + 1)) with he
  have he2 : ‖e‖ ≤ ((m + 1 : ℕ) : ℝ) ^ 2 / N := by
    by_cases hd : N ∣ m + 1
    · have h1 : (N : ℝ) ≤ (m + 1 : ℕ) := by exact_mod_cast Nat.le_of_dvd m.succ_pos hd
      have h2 : ‖e‖ ≤ N := (norm_sum_le_of_le (n := fun _ => (1 : ℝ)) _ fun k _ => by rw [norm_pow, hn1, one_pow]).trans (by simp)
      rw [le_div_iff₀ (by positivity)]
      calc ‖e‖ * N ≤ N * N := by gcongr
        _ ≤ ((m + 1 : ℕ) : ℝ) ^ 2 := by rw [sq]; gcongr
    · have h1 : ζ ^ (m + 1) ≠ 1 := fun h => hd ((hp.pow_eq_one_iff_dvd _).1 h)
      have h2 := mul_neg_geom_sum (ζ ^ (m + 1)) N
      rw [← pow_mul, mul_comm (m + 1) N, pow_mul, hp.pow_eq_one, one_pow, sub_self] at h2
      have h3 := (mul_eq_zero.1 h2).resolve_left (sub_ne_zero.2 h1.symm)
      have : e = 0 := by
        rw [he]
        have h4 : ∀ k ∈ range N, ζ ^ ((k + 1) * (m + 1)) = (ζ ^ (m + 1)) ^ k * ζ ^ (m + 1) := fun k _ => by
          rw [← pow_mul, ← pow_add]; congr 1; ring
        rw [sum_congr rfl h4, ← sum_mul, h3, zero_mul]
      rw [this, norm_zero]; positivity
  have key : (∑ k ∈ range N, ((z + (k + 1) - N) / N * -((x * ζ ^ (k + 1)) ^ (m + 1) / (m + 1 : ℕ)) +
      (x * ζ ^ (k + 1)) ^ (m + 1) / ((m : ℂ) + 1) ^ 2 / (2 * Real.pi * I))) -
      (-(N / (2 * Real.pi * I)) * (x ^ (m + 1) / ((m : ℂ) + 1) ^ 2) + -(x ^ (m + 1) / (m + 1 : ℕ)) / 2) =
      x ^ (m + 1) / (m + 1 : ℕ) * (-c - z / N * e + e / ((m + 1 : ℕ) * (2 * Real.pi * I))) := by
    have e1 : ∀ k ∈ range N, ((z + (k + 1) - N) / N * -((x * ζ ^ (k + 1)) ^ (m + 1) / (m + 1 : ℕ)) +
      (x * ζ ^ (k + 1)) ^ (m + 1) / ((m : ℂ) + 1) ^ 2 / (2 * Real.pi * I)) =
        x ^ (m + 1) / (m + 1 : ℕ) * (-(((k + 1 - N : ℂ) / N) * ζ ^ ((k + 1) * (m + 1))) - z / N * ζ ^ ((k + 1) * (m + 1)) +
          ζ ^ ((k + 1) * (m + 1)) / ((m + 1 : ℕ) * (2 * Real.pi * I))) := fun k _ => by
      rw [mul_pow, ← pow_mul]
      push_cast at hM0 ⊢
      have := two_pi_I_ne_zero
      field_simp; ring
    rw [sum_congr rfl e1, ← mul_sum, sum_add_distrib, sum_sub_distrib, sum_neg_distrib, ← mul_sum, ← sum_div, ← he]
    rw [show ∑ k ∈ range N, ((k + 1 - N : ℂ) / N) * ζ ^ ((k + 1) * (m + 1)) = c + N / (2 * Real.pi * I * (m + 1 : ℕ)) + 1 / 2 by rw [hc]; ring]
    push_cast at hM0 ⊢
    have := two_pi_I_ne_zero
    field_simp; ring
  rw [key, norm_mul, norm_div, norm_pow, Complex.norm_natCast]
  have b1 : ‖z / N * e‖ ≤ A * (((m + 1 : ℕ) : ℝ) ^ 2 / N) := by
    rw [norm_mul, norm_div, Complex.norm_natCast]
    exact mul_le_mul ((div_le_iff₀ (by positivity)).2 hz) he2 (norm_nonneg _) hA
  have b2 : ‖e / ((m + 1 : ℕ) * (2 * Real.pi * I))‖ ≤ ((m + 1 : ℕ) : ℝ) ^ 2 / N := by
    rw [norm_div, norm_mul, Complex.norm_natCast, norm_mul, norm_mul, norm_I, RCLike.norm_ofNat, norm_real, Real.norm_of_nonneg Real.pi_pos.le, mul_one]
    refine (div_le_self (norm_nonneg _) ?_).trans he2
    nlinarith [Real.pi_gt_three]
  have b3 := norm_add_le (-c - z / N * e) (e / ((m + 1 : ℕ) * (2 * Real.pi * I)))
  have b4 := norm_sub_le (-c) (z / N * e)
  rw [norm_neg] at b4
  have b5 : ‖-c - z / N * e + e / ((m + 1 : ℕ) * (2 * Real.pi * I))‖ ≤ (121 + A) / N * ((m + 1 : ℕ) : ℝ) ^ 2 := by
    refine b3.trans ((add_le_add (b4.trans (add_le_add cb b1)) b2).trans (le_of_eq ?_))
    push_cast; ring
  have b6 : ‖x‖ ^ (m + 1) / ((m + 1 : ℕ) : ℝ) ≤ r ^ (m + 1) :=
    (div_le_self (by positivity) hMr).trans (pow_le_pow_left₀ (norm_nonneg _) hx _)
  calc _ ≤ r ^ (m + 1) * ((121 + A) / N * ((m + 1 : ℕ) : ℝ) ^ 2) := mul_le_mul b6 b5 (norm_nonneg _) (by positivity)
    _ = _ := by ring

end MathlibExt.CyclicPoch
