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
-/

namespace QOU.Transcendental.Zeta.IntegerFunctionalEquation

open Complex Nat Real QOU.Infra.ZetaInvolutionParity

/-- **Trivial zeros from the `q`-involution.** For `m ≥ 1`, `ζ(−2m) = 0`. -/
theorem riemannZeta_neg_two_mul_of_bar (n : ℕ) :
    riemannZeta (-(2 * (n + 1) : ℕ)) = 0 := by
  rw [riemannZeta_neg_nat_eq_bernoulli',
    bernoulli'_odd_eq_zero_of_bar (n := 2 * (n + 1) + 1) (by
      exact ⟨n + 1, by ring⟩) (by omega)]
  simp

/-- `ζ(1 − 2m)` for `m ≥ 1` is the rational number `−B_{2m}/(2m)`. -/
theorem riemannZeta_one_sub_two_mul (n : ℕ) :
    riemannZeta (1 - 2 * ((n + 1 : ℕ) : ℂ)) = (zetaOneSubTwoMul (n + 1) : ℂ) := by
  have h : (1 : ℂ) - 2 * ((n + 1 : ℕ) : ℂ) = -((2 * n + 1 : ℕ) : ℂ) := by push_cast; ring
  rw [h, riemannZeta_neg_nat_eq_bernoulli, zetaOneSubTwoMul]
  have h2 : 2 * n + 1 + 1 = 2 * (n + 1) := by ring
  rw [h2, pow_succ, pow_mul]
  push_cast
  have : ((n : ℂ) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  have h3 : (2 * (n : ℂ) + 1 + 1) = 2 * ((n : ℂ) + 1) := by ring
  rw [h3]
  field_simp
  simp

/-- **The integer functional equation.** For `m ≥ 1`,
`ζ(2m) = ζ(1 − 2m) · (2πi)^{2m} / (2 · (2m−1)!)`. -/
theorem riemannZeta_two_mul_eq_formalPeriod (n : ℕ) :
    riemannZeta (2 * ((n + 1 : ℕ) : ℂ)) =
      riemannZeta (1 - 2 * ((n + 1 : ℕ) : ℂ)) * (2 * π * I) ^ (2 * (n + 1))
        / (2 * ((2 * n + 1)! : ℂ)) := by
  rw [riemannZeta_one_sub_two_mul, riemannZeta_two_mul_nat (Nat.succ_ne_zero n),
    zetaOneSubTwoMul]
  have h1 : 2 * (n + 1) - 1 = 2 * n + 1 := by omega
  have h2 : (2 * (n + 1))! = (2 * n + 2) * (2 * n + 1)! := by
    rw [show 2 * (n + 1) = (2 * n + 1) + 1 by ring, factorial_succ]
  have hI : (2 * (π : ℂ) * I) ^ (2 * (n + 1)) = (-1) ^ (n + 1) * 2 * 2 ^ (2 * n + 1) * (π : ℂ) ^ (2 * (n + 1)) := by
    rw [mul_pow, mul_pow, pow_mul I, I_sq, show 2 * (n + 1) = (2 * n + 1) + 1 by ring, pow_succ]
    ring
  rw [hI, h1, h2]
  have hf : ((2 * n + 1)! : ℂ) ≠ 0 := by exact_mod_cast factorial_ne_zero _
  have hn : ((n : ℂ) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  push_cast
  rw [pow_succ (-1 : ℂ) (n + 1)]
  field_simp

/-- **Mathlib's `ζ(2m)` is the formal even value at `P = 2πi`.** -/
theorem riemannZeta_two_mul_eq_formalZetaEven (n : ℕ) :
    riemannZeta (2 * ((n + 1 : ℕ) : ℂ)) = formalZetaEven (2 * π * I) (n + 1) := by
  rw [riemannZeta_two_mul_eq_formalPeriod, riemannZeta_one_sub_two_mul, formalZetaEven_eq]
  simp only [map_div₀, map_mul, map_natCast, map_ofNat, eq_ratCast]
  rw [mul_div_right_comm]

end QOU.Transcendental.Zeta.IntegerFunctionalEquation
