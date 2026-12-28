import QOU.Transcendental.MathlibExt.QDiffSummation.NormLaurentCoeffLe

/-!
# The Laurent series converges absolutely

Archimedean step: T1 summable_of_bounds
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

/-- If `bₙ rⁿ` is bounded for every `r > 0`, then `∑ bₙ rⁿ` converges for every `r > 0`. -/
theorem summable_of_bounds {b : ℤ → ℝ} (hb0 : ∀ n, 0 ≤ b n)
    (hb : ∀ r : ℝ, 0 < r → ∃ C, ∀ n : ℤ, b n * r ^ n ≤ C) {r : ℝ} (hr : 0 < r) :
    Summable fun n : ℤ => b n * r ^ n := by
  have hgeo : ∀ C : ℝ, Summable fun n : ℕ => C * (1 / 2 : ℝ) ^ n := fun C =>
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left C
  refine Summable.of_nat_of_neg ?_ ?_
  · obtain ⟨C, hC⟩ := hb (2 * r) (by positivity)
    refine Summable.of_nonneg_of_le (fun n => mul_nonneg (hb0 _) (zpow_nonneg hr.le _))
      (fun n => ?_) (hgeo C)
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_right (hC n) (by positivity))
    rw [zpow_natCast, zpow_natCast, mul_assoc, ← mul_pow]
    congr 2; ring
  · obtain ⟨C, hC⟩ := hb (r / 2) (by positivity)
    refine Summable.of_nonneg_of_le (fun n => mul_nonneg (hb0 _) (zpow_nonneg hr.le _))
      (fun n => ?_) (hgeo C)
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_right (hC (-n)) (by positivity))
    rw [zpow_neg, zpow_neg, zpow_natCast, zpow_natCast, mul_assoc, ← inv_pow, ← inv_pow, ← mul_pow]
    congr 2; field_simp

end MathlibExt.QDiffSummation
