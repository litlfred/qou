/-
  THE DISCRETE GAUSSIAN SUM EQUALS ITS INTEGRAL, UP TO `e^{−π²/a}`.

      | ∑_{n∈ℤ} e^{−a(n−c)²}  −  √(π/a) |  ≤  √(π/a) · 2q/(1−q),
      q = e^{−π²/a},

  uniformly in the shift `c`.

  `GaussianSumBound` gives `∑ ≤ 1 + ½√(π/a)` — a BOUND, one-sided, and lossy in
  the constant.  That is enough to prove a Laplace sum is `Θ(1/√a)` and not
  enough to say what the constant is.  This file gives the constant, and it is
  exactly the integral `√(π/a) = ∫_ℝ e^{−a(x−c)²}dx`, with an error that is not
  polynomially small but EXPONENTIALLY small.

  For the Kashaev application `a = √3π/N`, so `π²/a = πN/√3` and the error is
  `e^{−πN/√3}` — utterly below every other error in the development.  In other
  words: for the constant `c_σ`, replacing the sum over `k` by a Gaussian
  integral is free.  Everything that is lost is lost elsewhere.

  `GaussianThetaSum` already has the exact identity
  `∑_{n∈ℤ} e^{−a(n−c)²} = √(π/a)·Re θ₂(−c, iπ/a)`.  What this file adds is the
  one estimate that makes it usable: `θ₂ = 1 + O(e^{−π²/a})`.  The proof is
  Mathlib's own `norm_jacobiTheta₂_term_le` at `S = 0` — the argument `−c` is
  real, so the theta series has no growth from the `z` direction — summed
  against a two-sided geometric series via `n² ≥ |n|`.

  -- Ref: [leitner2026] QOU/MathlibExt/GaussianThetaSum.lean
  -- Ref: [leitner2026] QOU/MathlibExt/GaussianSumBound.lean
-/
import QOU.Transcendental.MathlibExt.GaussianThetaSum

/-!
# GaussianThetaBound

Poisson/Jacobi-theta discrepancy bound between discrete Gaussian sums and `√(π / a)`.

Archimedean step: T3 `im_I_mul_pi_div`. The remaining 3 statement(s) of this file are one per module in the `GaussianThetaBound/` chain; import `QOU.Transcendental.MathlibExt.GaussianThetaBound.AbsTsumGaussianSubSqrtLe` for all of them.

-/

namespace MathlibExt

open Complex Real

/-- `(iπ/a).im = π/a` — the modulus of the transformed lattice. -/
theorem im_I_mul_pi_div (a : ℝ) (ha : 0 < a) :
    (Complex.I * (π : ℂ) / (a : ℂ)).im = π / a := by
  simp [Complex.div_im, Complex.mul_im, Complex.mul_re, Complex.normSq_apply]
  field_simp

/-- The `n = 0` term of `θ₂` is `1`, whatever `z` and `τ`.

The lemma list is spelled out rather than left to `simp`/`norm_num`: with the
default simp set this one goal costs more than the 200000-heartbeat budget,
for no reason visible in the statement. -/
theorem jacobiTheta₂_term_zero (z τ : ℂ) : jacobiTheta₂_term 0 z τ = 1 := by
  simp only [jacobiTheta₂_term, Int.cast_zero, mul_zero, zero_mul, ne_eq,
    OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero, Complex.exp_zero]


end MathlibExt
