import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.BraidsAndKnots.eigenvalue_product_expansion

/-!
# Transcendental `ℝ` companion for `QOU.BraidKnot.eigenvalue_product_expansion`

Bridges the field-generic integer-power `lambdaSym` of
`QOU.BraidsAndKnots.eigenvalue_product_expansion` to `Real.rpow` and `Real.log`
behind `QOU/Transcendental/` (bean `qou-dk7p`), preserving the resolving
declaration `QOU.BraidKnot.log_lambdaSym_expansion`.
-/

namespace QOU.BraidKnot

/-- Over `ℝ` with `q > 0`, the exact `zpow` `lambdaSym q Z N` equals the `Real.rpow`
expression `q ^ (((Z - N)(Z + N - 1)) / 2) * ([2]_q / 2)^{Z N}`. -/
theorem lambdaSym_eq_rpow (q : ℝ) (_hq : 0 < q) (Z N : ℕ) :
    lambdaSym q Z N
      = q ^ (((Z : ℝ) - N) * (((Z : ℝ) + N) - 1) / 2)
        * (qInt2 q / 2) ^ (Z * N) := by
  unfold lambdaSym
  simp only [QOU.QInteger.ringZpow_eq_zpow, Ring.inverse_eq_inv', ← div_eq_mul_inv]
  have hexp : ((halfCrossingExp Z N : ℤ) : ℝ)
      = ((Z : ℝ) - N) * (((Z : ℝ) + N) - 1) / 2 := by
    have hZ := congrArg (Int.cast : ℤ → ℝ) (two_mul_halfCrossingExp Z N)
    push_cast at hZ
    linarith
  rw [← Real.rpow_intCast q (halfCrossingExp Z N), hexp]

/-- **Logarithmic four-term expansion** ([`prop:eigenvalue-product-expansion`]), for
`q > 0` and `(Z, N : ℕ)`, with `ℓ = ln q`, `ℓ₂ = ln([2]_q/2)`, `A = Z + N`, `T = (Z − N)/2`. -/
-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md
theorem log_lambdaSym_expansion (q : ℝ) (hq : 0 < q) (Z N : ℕ) :
    let A : ℝ := (Z : ℝ) + N
    let T : ℝ := ((Z : ℝ) - N) / 2
    Real.log |lambdaSym q Z N|
      = Real.log (qInt2 q / 2) * A ^ 2 / 4 + Real.log q * T * A
          - Real.log q * T - Real.log (qInt2 q / 2) * T ^ 2 := by
  intro A T
  have h2 : 0 < qInt2 q / 2 := by unfold qInt2; rw [Ring.inverse_eq_inv']; positivity
  have hpos : 0 < lambdaSym q Z N := by
    unfold lambdaSym
    simp only [QOU.QInteger.ringZpow_eq_zpow, Ring.inverse_eq_inv', ← div_eq_mul_inv]
    exact mul_pos (zpow_pos hq _) (pow_pos h2 _)
  rw [abs_of_pos hpos]
  unfold lambdaSym
  simp only [QOU.QInteger.ringZpow_eq_zpow, Ring.inverse_eq_inv', ← div_eq_mul_inv]
  rw [Real.log_mul (zpow_pos hq _).ne' (pow_pos h2 _).ne',
      Real.log_zpow, Real.log_pow]
  have h := log_lambdaSym_expansion_alg (Real.log q) (Real.log (qInt2 q / 2)) Z N
  dsimp only at h
  rw [invOf_eq_inv] at h
  simp only [A, T]
  rw [mul_comm _ (Real.log q), mul_comm _ (Real.log (qInt2 q / 2)), h]
  ring

end QOU.BraidKnot
