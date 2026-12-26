import QOU.Transcendental.MathlibExt.CotMittagLefflerReal
import Mathlib.NumberTheory.ZetaValues

/-!
# The cotangent after three terms, with a two-sided remainder

For `0 < y < 1`: `π cot(π y) = 1/y - (π²/3) y - ρ` with `(π⁴/45) y³ ≤ ρ ≤ (π⁴/45) y³ / (1 - y²)`.

Archimedean step: T2 Real.cot_three_term_bounds (the Mittag-Leffler series compared with `ζ(2)`, `ζ(4)`).
-/

namespace Real

/-- **Three terms of the cotangent, two-sided.** -/
theorem cot_three_term_bounds {y : ℝ} (h0 : 0 < y) (h1 : y < 1) :
    Real.pi ^ 4 / 45 * y ^ 3 ≤ 1 / y - Real.pi ^ 2 / 3 * y - Real.pi * Real.cot (Real.pi * y) ∧
      1 / y - Real.pi ^ 2 / 3 * y - Real.pi * Real.cot (Real.pi * y) ≤ Real.pi ^ 4 / 45 * y ^ 3 / (1 - y ^ 2) := by
  have hy2 : 0 < 1 - y ^ 2 := by nlinarith
  have z2 := ((hasSum_nat_add_iff' 1).2 hasSum_zeta_two).mul_left (2 * y)
  have z4 := ((hasSum_nat_add_iff' 1).2 hasSum_zeta_four).mul_left (2 * y ^ 3)
  simp only [Finset.sum_range_one, Nat.cast_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    zero_pow, div_zero, sub_zero, Nat.cast_add, Nat.cast_one] at z2 z4
  have hd := (hasSum_one_div_sub_cot h0 h1).sub z2
  have e : 1 / y - π * Real.cot (π * y) - 2 * y * (π ^ 2 / 6) =
      1 / y - π ^ 2 / 3 * y - π * Real.cot (π * y) := by ring
  rw [e] at hd
  have term : ∀ n : ℕ, 2 * y / (((n : ℝ) + 1) ^ 2 - y ^ 2) - 2 * y * (1 / ((n : ℝ) + 1) ^ 2) =
      2 * y ^ 3 / (((n : ℝ) + 1) ^ 2 * (((n : ℝ) + 1) ^ 2 - y ^ 2)) := by
    intro n
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have a3 : ((n : ℝ) + 1) ^ 2 - y ^ 2 ≠ 0 := by nlinarith
    field_simp; ring
  constructor
  · have h := hasSum_le (fun n : ℕ => ?_) z4 hd
    · calc _ = 2 * y ^ 3 * (π ^ 4 / 90) := by ring
        _ ≤ _ := h
    · beta_reduce
      rw [term, mul_one_div]
      have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      have a3 : 0 < ((n : ℝ) + 1) ^ 2 - y ^ 2 := by nlinarith
      refine div_le_div_of_nonneg_left (by positivity) (by positivity) ?_
      nlinarith [mul_nonneg (sq_nonneg ((n : ℝ) + 1)) (sq_nonneg y)]
  · have h := hasSum_le (fun n : ℕ => ?_) hd (z4.mul_right (1 - y ^ 2)⁻¹)
    · calc _ ≤ _ := h
        _ = _ := by rw [div_eq_mul_inv _ (1 - y ^ 2)]; ring
    · beta_reduce
      rw [term, mul_one_div, ← div_eq_mul_inv, div_div]
      have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      have hn1 : (1 : ℝ) ≤ ((n : ℝ) + 1) ^ 2 := by nlinarith
      refine div_le_div_of_nonneg_left (by positivity) (by positivity) ?_
      nlinarith [mul_nonneg (mul_nonneg (sq_nonneg ((n : ℝ) + 1)) (sq_nonneg y)) (sub_nonneg.2 hn1)]

end Real
