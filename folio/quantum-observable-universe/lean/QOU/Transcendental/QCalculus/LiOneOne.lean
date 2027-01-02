/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The double logarithm `Li_{1,1}` and its derivative

`Li_{1,1}(x, y) = Σ_n (Σ_{0 < m < n} x^m / (m n)) y^n` (Goncharov's convention). It converges for
`‖y‖ < 1` and `‖x y‖ < 1`, and there `∂/∂y Li_{1,1}(x, y) = -log (1 - x y) / (1 - y)`: the series
of the derivative is the Cauchy product of `Σ y^j` and `Σ (x y)^m / m`.

Archimedean step: T2 hasDerivAt_liOneOne
-/

set_option autoImplicit false

namespace QOU.MathlibExt

open Finset Metric

/-- The coefficient of `y^n` in `Li_{1,1}(x, y) = Σ_{0 < m < n} x^m y^n / (m n)`. -/
noncomputable def liOneOneCoeff (x : ℂ) (n : ℕ) : ℂ :=
  ∑ m ∈ Ioo 0 n, x ^ m / (m * n)

/-- The series of `Li_{1,1}(x, y)` converges for `‖y‖ < 1` and `‖x y‖ < 1`, and its sum has
`∂/∂y Li_{1,1}(x, y) = -log (1 - x y) / (1 - y)`. -/
theorem hasDerivAt_liOneOne {x y : ℂ} (hy : ‖y‖ < 1) (hxy : ‖x * y‖ < 1) :
    (Summable fun n => liOneOneCoeff x n * y ^ n) ∧
      HasDerivAt (fun y => ∑' n, liOneOneCoeff x n * y ^ n)
        (-Complex.log (1 - x * y) / (1 - y)) y := by
  set M : ℝ := max 1 ‖x‖ with hM
  have hM1 : 1 ≤ M := le_max_left _ _
  have hM0 : 0 < M := by linarith
  have hyM : ‖y‖ < M⁻¹ := by
    rw [← one_div, lt_div_iff₀ hM0, hM, mul_max_of_nonneg _ _ (norm_nonneg y), mul_one, max_lt_iff,
      ← norm_mul, mul_comm y x]
    exact ⟨hy, hxy⟩
  obtain ⟨r, hr, hr'⟩ := exists_between hyM
  have hr0 : 0 ≤ r := (norm_nonneg y).trans hr.le
  have hMr : M * r < 1 := by
    have := mul_lt_mul_of_pos_left hr' hM0
    rwa [mul_inv_cancel₀ hM0.ne'] at this
  have hMr0 : 0 ≤ M * r := by positivity
  set c : ℕ → ℂ := fun n => ∑ m ∈ Ioo 0 n, x ^ m / m with hc
  have hcn : ∀ n : ℕ, (∑ m ∈ Ioo 0 n, x ^ m / (m * n)) * n = c n := fun n => by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [hc]
    · have hn' : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hn.ne'
      rw [hc, sum_mul]
      exact sum_congr rfl fun m _ => by rw [← div_div, div_mul_cancel₀ _ hn']
  have hb : ∀ n : ℕ, ‖c n‖ ≤ n * M ^ (n - 1) := fun n => by
    refine (norm_sum_le _ _).trans ((sum_le_card_nsmul _ _ (M ^ (n - 1)) fun m hm => ?_).trans ?_)
    · obtain ⟨h0, h1⟩ := mem_Ioo.1 hm
      rw [norm_div, norm_pow, Complex.norm_natCast]
      have h2 : (1 : ℝ) ≤ m := by exact_mod_cast h0
      calc ‖x‖ ^ m / m ≤ ‖x‖ ^ m := div_le_self (by positivity) h2
        _ ≤ M ^ m := pow_le_pow_left₀ (norm_nonneg _) (le_max_right _ _) _
        _ ≤ M ^ (n - 1) := pow_le_pow_right₀ hM1 (by omega)
    · rw [nsmul_eq_mul, Nat.card_Ioo]
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast (by omega : n - 0 - 1 ≤ n)) (by positivity)
  have hu : Summable fun n : ℕ => (n : ℝ) * (M * r) ^ (n - 1) := by
    rw [← summable_nat_add_iff 1]
    have h1 := summable_pow_mul_geometric_of_norm_lt_one 1
      (r := M * r) (by rwa [Real.norm_of_nonneg hMr0])
    have h2 := summable_geometric_of_lt_one hMr0 hMr
    refine (h1.add h2).congr fun n => ?_
    rw [Nat.add_sub_cancel]; push_cast; ring
  have hbd : ∀ (n : ℕ) (z : ℂ), z ∈ ball (0 : ℂ) r →
      ‖(∑ m ∈ Ioo 0 n, x ^ m / (m * n)) * (n * z ^ (n - 1))‖ ≤ n * (M * r) ^ (n - 1) := by
    intro n z hz
    rw [← mul_assoc, hcn, norm_mul, norm_pow, mul_pow, ← mul_assoc]
    exact mul_le_mul (hb n) (pow_le_pow_left₀ (norm_nonneg _) (mem_ball_zero_iff.1 hz).le _)
      (by positivity) (by positivity)
  have hyb : y ∈ ball (0 : ℂ) r := mem_ball_zero_iff.2 hr
  have key := hasDerivAt_tsum_of_isPreconnected (𝕜 := ℂ) (y₀ := 0) hu isOpen_ball
    (convex_ball (0 : ℂ) r).isPreconnected
    (g := fun (n : ℕ) (z : ℂ) => (∑ m ∈ Ioo 0 n, x ^ m / (m * n)) * z ^ n)
    (g' := fun (n : ℕ) (z : ℂ) => (∑ m ∈ Ioo 0 n, x ^ m / (m * n)) * (n * z ^ (n - 1)))
    (fun n z _ => (hasDerivAt_pow n z).const_mul _) hbd
    (mem_ball_self ((norm_nonneg y).trans_lt hr))
    (summable_of_ne_finset_zero (s := {0}) fun n hn => by
      beta_reduce
      rw [zero_pow (by simpa using hn), mul_zero]) hyb
  have hsum : Summable fun n : ℕ => liOneOneCoeff x n * y ^ n := by
    refine Summable.of_norm_bounded_eventually_nat hu ?_
    filter_upwards [Filter.eventually_ge_atTop 1] with n hn
    refine le_trans ?_ (hbd n y hyb)
    have h1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    rw [norm_mul, norm_mul, norm_mul, Complex.norm_natCast, Nat.add_sub_cancel, pow_succ', norm_mul]
    refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right (hy.le.trans h1)
      (norm_nonneg _)) (norm_nonneg _)
  refine ⟨hsum, ?_⟩
  convert key using 1
  (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring)))
  have hs : Summable fun n : ℕ => (∑ m ∈ Ioo 0 n, x ^ m / (m * n)) * (n * y ^ (n - 1)) :=
    Summable.of_norm_bounded hu fun n => hbd n y hyb
  have hl := Complex.hasSum_taylorSeries_neg_log hxy
  have hln : Summable fun n : ℕ => ‖(x * y) ^ n / n‖ := by
    refine (summable_geometric_of_lt_one (norm_nonneg _) hxy).of_nonneg_of_le
      (fun _ => norm_nonneg _) fun n => ?_
    rw [norm_div, norm_pow, Complex.norm_natCast]
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · exact div_le_self (by positivity) (by exact_mod_cast hn)
  have hg : Summable fun n : ℕ => ‖y ^ n‖ := by
    simpa only [norm_pow] using summable_geometric_of_lt_one (norm_nonneg _) hy
  rw [hs.tsum_eq_zero_add, div_eq_mul_inv, ← hl.tsum_eq, ← tsum_geometric_of_norm_lt_one hy,
    tsum_mul_tsum_eq_tsum_sum_range_of_summable_norm hln hg]
  simp only [Nat.cast_zero, zero_mul, mul_zero, zero_add]
  refine tsum_congr fun n => ?_
  rw [← mul_assoc, hcn, Nat.add_sub_cancel, hc, sum_mul, range_eq_Ico]
  symm
  refine sum_subset_zero_on_sdiff (fun m hm => mem_Ico.2 ⟨Nat.zero_le _, (mem_Ioo.1 hm).2⟩)
    (fun m hm => ?_) fun m hm => ?_
  · have hm0 : m = 0 := by
      have := mem_sdiff.1 hm
      simp only [mem_Ico, mem_Ioo, not_and] at this
      omega
    simp [hm0]
  · have h1 : m + (n - m) = n := by have := mem_Ioo.1 hm; omega
    rw [mul_pow]
    conv_lhs => rw [← h1, pow_add]
    ring

end QOU.MathlibExt
