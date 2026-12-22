import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# `QCltFMN`, step 6 of 12: `pow_le_factorial_mul_exp`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `pow_le_factorial_mul_exp`
-/

namespace QOU.Observations.QCltFMN

/-- `(m+3)^(m+1) ≤ (m+3)!·e^m/2`: Stirling-type bound that keeps the constant small. -/
theorem pow_le_factorial_mul_exp (m : ℕ) :
    ((m : ℝ) + 3) ^ (m + 1) ≤ (m + 3).factorial * (Real.exp 1 ^ m / 2) := by
  induction m with
  | zero => norm_num [Nat.factorial]
  | succ m ih =>
    have hm : (0 : ℝ) < (m : ℝ) + 3 := by positivity
    have h1 : ((m : ℝ) + 4) ^ (m + 1) ≤ ((m : ℝ) + 3) ^ (m + 1) * Real.exp 1 := by
      have e : (m : ℝ) + 4 = (m + 3) * (1 + 1 / (m + 3)) := by field_simp; ring
      rw [e, mul_pow]
      refine mul_le_mul_of_nonneg_left ?_ (by positivity)
      calc (1 + 1 / ((m : ℝ) + 3)) ^ (m + 1) ≤ Real.exp (1 / ((m : ℝ) + 3)) ^ (m + 1) := by
            refine pow_le_pow_left₀ (by positivity) ?_ _
            have := Real.add_one_le_exp (1 / ((m : ℝ) + 3)); linarith
        _ = Real.exp ((m + 1) / (m + 3)) := by
            rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
        _ ≤ Real.exp 1 := by
            refine Real.exp_le_exp.2 ?_
            rw [div_le_one hm]; linarith
    calc (((m + 1 : ℕ) : ℝ) + 3) ^ (m + 1 + 1) = ((m : ℝ) + 4) * ((m : ℝ) + 4) ^ (m + 1) := by
          push_cast; ring
      _ ≤ ((m : ℝ) + 4) * (((m + 3).factorial * (Real.exp 1 ^ m / 2)) * Real.exp 1) := by
          refine mul_le_mul_of_nonneg_left (h1.trans ?_) (by positivity)
          exact mul_le_mul_of_nonneg_right ih (Real.exp_pos 1).le
      _ = _ := by
          rw [show m + 1 + 3 = (m + 3) + 1 by ring, Nat.factorial_succ (m + 3)]
          push_cast; ring

end QOU.Observations.QCltFMN
