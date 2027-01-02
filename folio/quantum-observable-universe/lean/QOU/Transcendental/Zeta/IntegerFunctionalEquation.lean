import MathlibExt.ZetaInvolutionParity
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# Bridge: the integer functional equation of `ζ` at `P = 2πi`

This file connects `MathlibExt.ZetaInvolutionParity` to Mathlib's analytic `riemannZeta`.

* `riemannZeta_neg_two_mul_of_bar`: the trivial zeros `ζ(−2m) = 0`, `m ≥ 1`. They are derived
  from the `q`-involution identity `B(−h) = B(h) − h` through
  `ζ(−j) = −B'_{j+1}/(j+1)`. Mathlib's own `riemannZeta_neg_two_mul_nat_add_one` is not used.
* `riemannZeta_two_mul_eq_formalPeriod`: for `m ≥ 1`,
  `ζ(2m) = ζ(1 − 2m) · (2πi)^{2m} / (2 · (2m−1)!)`. This is the functional equation
  `s ↦ 1 − s` at the positive even integers. The `q`-involution does not give it. It uses
  Euler's evaluation of `ζ(2m)`, whose algebraic shadow is the formal-period identity
  `formalZetaEven_eq`.
* `riemannZeta_two_mul_eq_formalZetaEven`: Mathlib's `ζ(2m)` is `formalZetaEven` at
  `P = 2πi`.

The analytic input is Mathlib's `riemannZeta_two_mul_nat` (Fourier series of Bernoulli
polynomials) and `riemannZeta_neg_nat_eq_bernoulli'` (Hurwitz continuation).

Archimedean step: T2 `riemannZeta_neg_two_mul_of_bar`. The remaining 3 statement(s) of this file are one per module in the `IntegerFunctionalEquation/` chain; import `QOU.Transcendental.Zeta.IntegerFunctionalEquation.RiemannZetaTwoMulEqFormalZetaEven` for all of them.
-/

namespace QOU.Transcendental.Zeta.IntegerFunctionalEquation

open Complex Nat Real ZetaInvolutionParity

/-- **Trivial zeros from the `q`-involution.** For `m ≥ 1`, `ζ(−2m) = 0`. -/
theorem riemannZeta_neg_two_mul_of_bar (n : ℕ) :
    riemannZeta (-(2 * (n + 1) : ℕ)) = 0 := by
  rw [riemannZeta_neg_nat_eq_bernoulli',
    bernoulli'_eq_zero_of_odd_of_bar (n := 2 * (n + 1) + 1) (by
      exact ⟨n + 1, by ring⟩) (by omega)]
  simp

end QOU.Transcendental.Zeta.IntegerFunctionalEquation
