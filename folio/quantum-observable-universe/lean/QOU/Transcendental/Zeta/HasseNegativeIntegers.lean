import MathlibExt.HasseNewtonZeta
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# Hasse's series at the negative integers equals Mathlib's `ζ(−m)`

`MathlibExt.HasseNewtonZeta` proves, in `ℚ⟦t⟧` and with no analysis, that the truncated Hasse
sum `H(m) = Σ_{n ≤ m} 2^{−n−1} Σ_k (−1)^k C(n,k) (k+1)^m` equals
`(1 − 2^{m+1}) · (−B'_{m+1}/(m+1))`. Mathlib's `riemannZeta_neg_nat_eq_bernoulli'` identifies
`−B'_{m+1}/(m+1)` with `riemannZeta (−m)`, which is defined by analytic continuation. So the
continued value is recovered as a finite rational sum at level `m` of the Newton filtration:
`(1 − 2^{1+m}) ζ(−m) = H(m)`.
-/

namespace QOU.Transcendental.Zeta.HasseNegativeIntegers

open QOU.Infra.HasseNewton

/-- **Hasse–Sondow at `s = −m`**: `(1 − 2^{1+m}) ζ(−m)` equals the finite Hasse sum `H(m)`,
the level-`m` truncation of the Newton-filtration series. -/
theorem one_sub_two_pow_mul_riemannZeta_neg_nat (m : ℕ) :
    (1 - 2 ^ (m + 1) : ℂ) * riemannZeta (-(m : ℂ)) = (H m : ℂ) := by
  rw [riemannZeta_neg_nat_eq_bernoulli', hasse_value]
  push_cast
  ring

end QOU.Transcendental.Zeta.HasseNegativeIntegers
