import Mathlib.Algebra.BigOperators.Field
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.RingTheory.RootsOfUnity.Complex
import QOU.Transcendental.MathlibExt.CyclicPoch.InvOneSubExp

/-!
# The coefficients of `upperLog`

Archimedean step: T3 coef_bound
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex Finset

/-- `Σ_{k=1}^N ((k - N)/N) q^{km} = N/(2πi m) + 1/2 + O(m²/N)`. For `m < N` the sum is `1/(1 - q^{-m})`; for large `m` the bound is
trivial. -/
theorem coef_bound {N m : ℕ} (hN : N ≠ 0) (hm : m ≠ 0) :
    ‖∑ k ∈ range N, ((k + 1 - N : ℂ) / N) * cexp (2 * Real.pi * I / N) ^ ((k + 1) * m) - N / (2 * Real.pi * I * m) - 1 / 2‖ ≤
      120 * m ^ 2 / N := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hN
  have hmr : (1 : ℝ) ≤ m := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hm
  have hmc : (m : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hm
  have hπ := Real.pi_gt_three
  have hπ' := Real.pi_lt_d2
  have hp : IsPrimitiveRoot (cexp (2 * Real.pi * I / N)) N := isPrimitiveRoot_exp N hN
  have hn1 : ‖cexp (2 * Real.pi * I / N)‖ = 1 := hp.norm'_eq_one hN
  set w : ℂ := 2 * Real.pi * I * m / N with hw
  have hw0 : w ≠ 0 := div_ne_zero (mul_ne_zero two_pi_I_ne_zero hmc) hN'
  have hwn : ‖w‖ = 2 * Real.pi * m / N := by
    rw [hw, norm_div, norm_mul, norm_mul, norm_mul, norm_I, Complex.norm_natCast, Complex.norm_natCast, RCLike.norm_ofNat, norm_real, Real.norm_of_nonneg Real.pi_pos.le, mul_one]
  have hwi : w⁻¹ = N / (2 * Real.pi * I * m) := by rw [hw, inv_div]
  rcases le_or_gt ‖w‖ 1 with h1 | h1
  · -- `m < N`
    have hmN : m < N := by
      rw [hwn, div_le_one (by positivity)] at h1
      have : (m : ℝ) < N := by nlinarith
      exact_mod_cast this
    set ω := cexp (2 * Real.pi * I / N) ^ m with hω
    have hω1 : ω ≠ 1 := hp.pow_ne_one_of_pos_of_lt hm hmN
    have hωN : ω ^ N = 1 := by rw [hω, ← pow_mul, mul_comm m N, pow_mul, hp.pow_eq_one, one_pow]
    have hωw : ω⁻¹ = cexp (-w) := by rw [hω, ← exp_nat_mul, exp_neg]; congr 2; rw [hw]; ring
    have tel : ∀ n : ℕ, (∑ k ∈ range n, ((k : ℂ) + 1) * ω ^ (k + 1)) * (ω - 1) = n * ω ^ (n + 1) - ∑ k ∈ range n, ω ^ (k + 1) := fun n => by
      induction n with
      | zero => simp
      | succ n ih => rw [sum_range_succ, sum_range_succ, add_mul, ih]; push_cast; ring
    have g0 : ∑ k ∈ range N, ω ^ (k + 1) = 0 := by
      have := mul_neg_geom_sum ω N
      rw [hωN, sub_self] at this
      have := (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hω1.symm)
      simp only [pow_succ, ← sum_mul, this, zero_mul]
    have hs : ∑ k ∈ range N, ((k + 1 - N : ℂ) / N) * cexp (2 * Real.pi * I / N) ^ ((k + 1) * m) = (1 - cexp (-w))⁻¹ := by
      have e : ∀ k ∈ range N, ((k + 1 - N : ℂ) / N) * cexp (2 * Real.pi * I / N) ^ ((k + 1) * m) =
          (((k : ℂ) + 1) * ω ^ (k + 1)) / N - ω ^ (k + 1) := fun k _ => by
        rw [mul_comm (k + 1) m, pow_mul, ← hω]; field_simp
      rw [sum_congr rfl e, sum_sub_distrib, g0, sub_zero, ← sum_div, ← hωw]
      have h2 := tel N
      rw [g0, sub_zero, pow_succ, hωN, one_mul] at h2
      have hω0 : ω ≠ 0 := by rintro h; rw [h, zero_pow hN] at hωN; exact zero_ne_one hωN
      have h3 : ω - 1 ≠ 0 := sub_ne_zero.2 hω1
      rw [eq_div_of_mul_eq h3 h2]
      field_simp
    rw [hs, ← hwi]
    refine (norm_inv_one_sub_exp_le hw0 h1).trans ?_
    rw [hwn, ← mul_div_assoc]
    refine div_le_div_of_nonneg_right ?_ (by positivity)
    nlinarith [mul_le_mul_of_nonneg_left hmr (by positivity : (0 : ℝ) ≤ m)]
  · -- the trivial bound
    rw [hwn, lt_div_iff₀ (by positivity), one_mul] at h1
    have a : ‖∑ k ∈ range N, ((k + 1 - N : ℂ) / N) * cexp (2 * Real.pi * I / N) ^ ((k + 1) * m)‖ ≤ N := by
      refine (norm_sum_le_of_le (f := _) (n := fun _ => (1 : ℝ)) _ fun k hk => ?_).trans (by simp)
      have hk := mem_range.1 hk
      have hk' : (k : ℝ) + 1 ≤ N := by exact_mod_cast hk
      rw [norm_mul, norm_pow, hn1, one_pow, mul_one, norm_div, Complex.norm_natCast,
        show (k + 1 - N : ℂ) = ((k + 1 - N : ℝ) : ℂ) by push_cast; ring, norm_real, Real.norm_eq_abs, div_le_one (by positivity), abs_le]
      constructor <;> linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
    have b : ‖(N : ℂ) / (2 * Real.pi * I * m)‖ ≤ N := by
      rw [← hwi, norm_inv, hwn, inv_div]
      refine div_le_self (by positivity) ?_
      nlinarith
    have c := norm_sub_le (∑ k ∈ range N, ((k + 1 - N : ℂ) / N) * cexp (2 * Real.pi * I / N) ^ ((k + 1) * m) - N / (2 * Real.pi * I * m)) (1 / 2)
    have d := norm_sub_le (∑ k ∈ range N, ((k + 1 - N : ℂ) / N) * cexp (2 * Real.pi * I / N) ^ ((k + 1) * m)) (N / (2 * Real.pi * I * m))
    have e : ‖(1 / 2 : ℂ)‖ = 1 / 2 := by norm_num
    rw [e] at c
    refine c.trans ?_
    rw [le_div_iff₀ (by positivity)]
    have f : (N : ℝ) * N ≤ (2 * Real.pi * m) * (2 * Real.pi * m) := by gcongr
    have g : 2 * Real.pi * m * (2 * Real.pi * m) ≤ 40 * (m : ℝ) ^ 2 := by
      have : Real.pi * Real.pi ≤ 10 := by nlinarith
      nlinarith [mul_le_mul_of_nonneg_right this (sq_nonneg (m : ℝ))]
    calc _ ≤ (2.5 * (N : ℝ)) * N := by gcongr; linarith
      _ ≤ _ := by nlinarith

end QOU.MathlibExt.CyclicPoch
