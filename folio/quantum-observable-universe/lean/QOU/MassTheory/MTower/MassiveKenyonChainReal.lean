import QOU.MassTheory.MTower.MassiveKenyonChain
import Mathlib.Analysis.Complex.Trigonometric

/-!
# The colour ladder as a massive Kenyon chain — evaluation layer (`ℝ`)

Archimedean half (§7c) of `QOU/MassTheory/MTower/MassiveKenyonChain.lean`, for
`prop:colour-ladder-massive-kenyon-chain`. At `q = e^λ`: `m² = [2] − 2 = 4 sinh²(λ/2)`
(`mass_sq_sinh`) and `[n] = sinh(nλ)/sinh λ` (`qIntBal_sinh`). For `Q = q² > 1` the exact error
terms of the generic file are bounded geometrically: `(Q + 1)/Q^{k+2}` for the squared coupling
(`coupling_rate_bound`) and `(Q + 1)/Q^{k+1}` for the diagonal (`diag_rate_bound`).

No `sorry`, no axiom.
-/

namespace QOU.MassTheory.MTower.MassiveKenyonChain

open MathlibExt.Electrical.Ladder

/-- `m² = [2] − 2 = 4 sinh²(λ/2)` at `q = e^λ`. -/
theorem mass_sq_sinh (l : ℝ) :
    Real.exp l + (Real.exp l)⁻¹ - 2 = 4 * Real.sinh (l / 2) ^ 2 := by
  rw [Real.sinh_eq]
  have e1 : Real.exp (l / 2) * Real.exp (l / 2) = Real.exp l := by
    rw [← Real.exp_add]; ring_nf
  have e2 : Real.exp (-(l / 2)) * Real.exp (-(l / 2)) = (Real.exp l)⁻¹ := by
    rw [← Real.exp_add, ← Real.exp_neg]; ring_nf
  have e3 : Real.exp (l / 2) * Real.exp (-(l / 2)) = 1 := by
    rw [← Real.exp_add]; simp
  linear_combination -e1 - e2 + 2 * e3

/-- `[n] = sinh(nλ)/sinh λ` at `q = e^λ`. -/
theorem qIntBal_sinh (l : ℝ) (n : ℕ) :
    qIntBal (Real.exp l) n = Real.sinh (n * l) / Real.sinh l := by
  have h1 : Real.exp l ^ n = Real.exp (n * l) := (Real.exp_nat_mul l n).symm
  have h2 : (Real.exp l)⁻¹ ^ n = Real.exp (-(n * l)) := by
    rw [← Real.exp_neg, ← Real.exp_nat_mul]; ring_nf
  unfold qIntBal
  rw [h1, h2, ← Real.exp_neg l, Real.sinh_eq, Real.sinh_eq,
    div_div_div_cancel_right₀ (two_ne_zero : (2 : ℝ) ≠ 0)]

/-- **Explicit rate for the coupling.** For `Q > 1`,
`|tan²(β_k/2) − 1/Q| = (Q² − 1)/(Q(Q^{k+2} − 1)) ≤ (Q + 1)/Q^{k+2}`. -/
theorem coupling_rate_bound (Q : ℝ) (hQ : 1 < Q) (k : ℕ) :
    (Q ^ 2 - 1) / (Q * (Q ^ (k + 2) - 1)) ≤ (Q + 1) / Q ^ (k + 2) := by
  have hP : Q ≤ Q ^ (k + 2) := by
    calc Q = Q ^ 1 := (pow_one Q).symm
      _ ≤ Q ^ (k + 2) := pow_le_pow_right₀ hQ.le (by omega)
  have hP1 : 0 < Q ^ (k + 2) - 1 := by linarith
  have hQ0 : 0 < Q := by linarith
  rw [div_le_div_iff₀ (mul_pos hQ0 hP1) (by positivity)]
  nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ Q + 1) (sub_nonneg.mpr hP)]

/-- **Explicit rate for the diagonal.** For `Q > 1`,
`|diag_k − (1 + 1/Q)| = (Q² − 1)/(Q(Q^{k+1} − 1)) ≤ (Q + 1)/Q^{k+1}`. -/
theorem diag_rate_bound (Q : ℝ) (hQ : 1 < Q) (k : ℕ) :
    (Q ^ 2 - 1) / (Q * (Q ^ (k + 1) - 1)) ≤ (Q + 1) / Q ^ (k + 1) := by
  have hP : Q ≤ Q ^ (k + 1) := by
    calc Q = Q ^ 1 := (pow_one Q).symm
      _ ≤ Q ^ (k + 1) := pow_le_pow_right₀ hQ.le (by omega)
  have hP1 : 0 < Q ^ (k + 1) - 1 := by linarith
  have hQ0 : 0 < Q := by linarith
  rw [div_le_div_iff₀ (mul_pos hQ0 hP1) (by positivity)]
  nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ Q + 1) (sub_nonneg.mpr hP)]


end QOU.MassTheory.MTower.MassiveKenyonChain
