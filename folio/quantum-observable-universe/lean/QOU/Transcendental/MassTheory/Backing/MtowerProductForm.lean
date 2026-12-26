/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The product form of the `q`-dilogarithm

For complex `q` with `|q| > 1` and complex `x` with `|x| < |q|`, with `h = q − q⁻¹` and `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`,

  `Σ_{n ≥ 1} (−1)ⁿ⁺¹ xⁿ / (n [n]) = h Σ_{m ≥ 0} log (1 + x q^{−(2m+1)})`,

both series converging absolutely. The double series `(−1)ⁿ⁺¹ (x q^{−(2m+1)})ⁿ / n` is dominated by the product of the
geometric series in `|x|/|q|` and in `|q|⁻²`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Backing.MtowerProductForm

variable {q x : ℂ}

/-- The terms of the double series. -/
noncomputable def term (q x : ℂ) (n m : ℕ) : ℂ := (-1) ^ (n + 1) * (x * q⁻¹ ^ (2 * m + 1)) ^ n / n

/-- `[n]`. -/
noncomputable def qint (q : ℂ) (n : ℕ) : ℂ := (q ^ n - q⁻¹ ^ n) / (q - q⁻¹)

theorem norm_term_le (x : ℂ) (hq : 1 < ‖q‖) (n m : ℕ) :
    ‖term q x n m‖ ≤ (‖x‖ * ‖q‖⁻¹) ^ n * (‖q‖⁻¹ ^ 2) ^ m := by
  have h0 : 0 < ‖q‖ := one_pos.trans hq
  have h1 : ‖q‖⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hq.le
  have h2 : (0 : ℝ) ≤ ‖q‖⁻¹ := inv_nonneg.2 h0.le
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [term, Nat.cast_zero, div_zero, norm_zero]; positivity
  have h3 : ‖term q x n m‖ ≤ ((‖x‖ * ‖q‖⁻¹) * (‖q‖⁻¹ ^ 2) ^ m) ^ n := by
    rw [term, norm_div, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_pow, norm_mul, norm_pow,
      norm_inv, Complex.norm_natCast, pow_succ, pow_mul, mul_comm ((‖q‖⁻¹ ^ 2) ^ m), ← mul_assoc]
    exact div_le_self (by positivity) (by exact_mod_cast hn)
  refine h3.trans ?_
  rw [mul_pow]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  exact pow_le_of_le_one (by positivity) (pow_le_one₀ (by positivity) (pow_le_one₀ h2 h1)) hn.ne'

theorem summable_term (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) :
    Summable fun p : ℕ × ℕ => term q x p.1 p.2 := by
  have h0 : 0 < ‖q‖ := one_pos.trans hq
  have h2 : (0 : ℝ) ≤ ‖q‖⁻¹ := inv_nonneg.2 h0.le
  have h1 : ‖q‖⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have h3 : ‖x‖ * ‖q‖⁻¹ < 1 := by rw [← div_eq_mul_inv, div_lt_one h0]; exact hx
  have hs := (summable_geometric_of_lt_one (by positivity) h3).mul_of_nonneg
    (summable_geometric_of_lt_one (r := ‖q‖⁻¹ ^ 2) (by positivity) (pow_lt_one₀ h2 h1 two_ne_zero))
    (fun _ => by positivity) (fun _ => by positivity)
  exact Summable.of_norm_bounded hs fun p => norm_term_le x hq p.1 p.2

/-- The sum over the radial nodes. -/
theorem hasSum_nodes (x : ℂ) (hq : 1 < ‖q‖) (n : ℕ) :
    HasSum (fun m => term q x n m) ((q - q⁻¹)⁻¹ * ((-1) ^ (n + 1) * x ^ n / (n * qint q n))) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp only [term, Nat.cast_zero, div_zero, zero_mul, mul_zero]; exact hasSum_zero
  have h0 : 0 < ‖q‖ := one_pos.trans hq
  have hq0 : q ≠ 0 := norm_pos_iff.1 h0
  have h1 : ‖q⁻¹ ^ (2 * n)‖ < 1 := by
    rw [norm_pow, norm_inv]
    exact pow_lt_one₀ (inv_nonneg.2 h0.le) (inv_lt_one_of_one_lt₀ hq) (by omega)
  have h2 : ∀ k : ℕ, 0 < k → q ^ k - q⁻¹ ^ k ≠ 0 := fun k hk h3 => by
    have h4 : ‖q ^ k‖ = ‖q⁻¹ ^ k‖ := by rw [sub_eq_zero.1 h3]
    rw [norm_pow, norm_pow, norm_inv] at h4
    have h5 : 1 < ‖q‖ ^ k := one_lt_pow₀ hq hk.ne'
    have h6 : ‖q‖⁻¹ ^ k < 1 := pow_lt_one₀ (inv_nonneg.2 h0.le) (inv_lt_one_of_one_lt₀ hq) hk.ne'
    linarith
  have h3 : q - q⁻¹ ≠ 0 := by simpa using h2 1 one_pos
  have h4 := (hasSum_geometric_of_norm_lt_one h1).mul_left ((-1) ^ (n + 1) * x ^ n / n * q⁻¹ ^ n)
  have h5 : (1 - q⁻¹ ^ (2 * n))⁻¹ = q ^ n * (q ^ n - q⁻¹ ^ n)⁻¹ := by
    have h6 : q ^ n * q⁻¹ ^ n = 1 := by rw [← mul_pow, mul_inv_cancel₀ hq0, one_pow]
    have h7 : q ^ n - q⁻¹ ^ n = q ^ n * (1 - q⁻¹ ^ (2 * n)) := by
      rw [two_mul, pow_add]; linear_combination q⁻¹ ^ n * h6
    rw [h7, mul_inv, mul_inv_cancel_left₀ (pow_ne_zero n hq0)]
  convert h4 using 1
  · refine funext fun m => ?_
    rw [term, mul_pow, ← pow_mul, ← pow_mul, show (2 * m + 1) * n = n + 2 * n * m by ring, pow_add]
    ring
  · rw [h5, qint, inv_pow]
    have h8 := h2 n hn
    have h9 : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
    rw [inv_pow] at h8
    have h10 : q ^ n ≠ 0 := pow_ne_zero n hq0
    rw [div_eq_mul_inv, div_eq_mul_inv, div_eq_mul_inv, mul_inv, mul_inv, inv_inv]
    calc _ = ((q - q⁻¹)⁻¹ * (q - q⁻¹)) * ((-1) ^ (n + 1) * x ^ n * (n : ℂ)⁻¹ * (q ^ n - (q ^ n)⁻¹)⁻¹) := by ring
      _ = ((q ^ n)⁻¹ * q ^ n) * ((-1) ^ (n + 1) * x ^ n * (n : ℂ)⁻¹ * (q ^ n - (q ^ n)⁻¹)⁻¹) := by
        rw [inv_mul_cancel₀ h3, inv_mul_cancel₀ h10]
      _ = _ := by ring

/-- The sum over the powers of `x`. -/
theorem hasSum_log (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) (m : ℕ) :
    HasSum (fun n => term q x n m) (Complex.log (1 + x * q⁻¹ ^ (2 * m + 1))) := by
  have h0 : 0 < ‖q‖ := one_pos.trans hq
  refine Complex.hasSum_taylorSeries_log ?_
  rw [norm_mul, norm_pow, norm_inv, pow_succ', ← mul_assoc]
  have h1 : ‖x‖ * ‖q‖⁻¹ < 1 := by rw [← div_eq_mul_inv, div_lt_one h0]; exact hx
  have h2 : ‖q‖⁻¹ ^ (2 * m) ≤ 1 := pow_le_one₀ (inv_nonneg.2 h0.le) (inv_le_one_of_one_le₀ hq.le)
  exact (mul_le_of_le_one_right (by positivity) h2).trans_lt h1

/-- The left-hand terms. -/
noncomputable def coeff (q x : ℂ) (n : ℕ) : ℂ := (-1) ^ (n + 1) * x ^ n / (n * qint q n)

/-- The right-hand terms. -/
noncomputable def node (q x : ℂ) (m : ℕ) : ℂ := Complex.log (1 + x * q⁻¹ ^ (2 * m + 1))

theorem sub_inv_ne_zero (hq : 1 < ‖q‖) : q - q⁻¹ ≠ 0 := fun h => by
  have h4 : ‖q‖ = ‖q‖⁻¹ := by rw [← norm_inv, ← sub_eq_zero.1 h]
  have h5 : ‖q‖⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  linarith

theorem summable_coeff (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) : Summable (coeff q x) := by
  have h1 : Summable fun n => (q - q⁻¹)⁻¹ * coeff q x n :=
    (summable_term hx hq).prod.congr fun n => (hasSum_nodes x hq n).tsum_eq
  exact (summable_mul_left_iff (inv_ne_zero (sub_inv_ne_zero hq))).1 h1

theorem summable_node (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) : Summable (node q x) :=
  (summable_term hx hq).prod_symm.prod.congr fun m => (hasSum_log hx hq m).tsum_eq

theorem tsum_coeff (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) : ∑' n, coeff q x n = (q - q⁻¹) * ∑' m, node q x m := by
  have h4 : ∑' m, ∑' n, term q x n m = ∑' n, ∑' m, term q x n m :=
    (summable_term hx hq).tsum_comm' (fun n => (hasSum_nodes x hq n).summable) fun m => (hasSum_log hx hq m).summable
  have h5 : ∑' m, node q x m = (q - q⁻¹)⁻¹ * ∑' n, coeff q x n := by
    rw [← tsum_mul_left]
    exact (tsum_congr fun m => (hasSum_log hx hq m).tsum_eq.symm).trans
      (h4.trans (tsum_congr fun n => (hasSum_nodes x hq n).tsum_eq))
  rw [h5, mul_inv_cancel_left₀ (sub_inv_ne_zero hq)]

/-- **The product form.** Both series converge absolutely, and they agree up to the factor `h`. The term `n = 0` of
the first series is `0`. -/
theorem product_form (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) :
    (Summable fun n => ‖coeff q x n‖) ∧ (Summable fun m => ‖node q x m‖) ∧
      ∑' n, coeff q x n = (q - q⁻¹) * ∑' m, node q x m :=
  ⟨(summable_coeff hx hq).norm, (summable_node hx hq).norm, tsum_coeff hx hq⟩

end QOU.Transcendental.MassTheory.Backing.MtowerProductForm
