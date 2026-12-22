/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.SolutionAtInfinity
import QOU.Transcendental.QCalculus.HahnExtonConnection.FLocatedCut
import QOU.Transcendental.QCalculus.HahnExtonConnection.PhiLocatedCut
import QOU.Transcendental.QCalculus.HahnExtonConnection.ThetaLocatedCut
import QOU.Transcendental.QCalculus.HahnExtonConnection.ULocatedCut

/-!
# The connection formula of the Hahn–Exton `q`-Bessel function

Source: T. Morita, *A connection formula of the Hahn–Exton `q`-Bessel function*, SIGMA 7 (2011),
115, Theorem 1, equation (4); arXiv 1105.1998.

Let `0 < |p| < 1`, let `s` stand for `p^ν`, and suppose that `s²` is not a power of `p`. The
Hahn–Exton equation has one solution at infinity `zInf p s x = θ_p(-p² s/x)⁻¹ ∑ a_n x⁻ⁿ` with
`a_0 = 1` (`zInf_equation`). The formula (`connection_formula`) writes it as a combination of the
two solutions `₁φ₁(0; p s²; p, x)` and `₁φ₁(0; p s⁻²; p, s⁻² x)` at the origin.

**Proof.** Put `c = s²` and `t = 1/x`.

1. The series `∑ a_n tⁿ` converges for every `t`, and `a_n = p^{n(n-1)/2} (-p²)ⁿ b_n`, where
   `b_n` is the coefficient of `τⁿ` in `1 / ((c τ; p)_∞ (τ; p)_∞)` (`a_eq`). Morita writes the sum
   as the `p`-Laplace transform of its `p`-Borel transform. That transform gives back the same
   sum, so no contour integral is needed.
2. Partial fractions express `b_n` as a sum over the poles `c⁻¹ p⁻ᵏ` and `p⁻ᵏ`. For the finite
   products this is algebra over any commutative ring
   (`QOU.Core.QPochhammerPartialFractions`). The sum over the poles also makes sense for `n < 0`,
   where it is `0` (`coeff_neg`), and for `n = 0`, where it is `1` (`coeff_zero`). Both follow by
   letting the number of factors tend to infinity (`tendsto_family`).
3. The product of the theta series and `₁φ₁` is a Laurent series in `t` whose coefficients are the
   sums over one family of poles (`hasSum_family`). Adding the two families gives `∑ a_n tⁿ`,
   because the coefficients with `n < 0` cancel (`hasSum_f`).

Every series used here is a pair of located cuts with a geometric rate (`f_convergesTo`,
`phi11_convergesTo`, `theta_convergesTo`, `U_convergesTo`).

**Differences from the printed statement.** Morita excludes `x ∈ p^{ν+2} p^ℤ`, where the theta
factor in the denominator vanishes. In Lean division by zero is zero, so there both sides are zero
and the formula says nothing. The condition on `s²` is implicit in the source, whose formula
divides by `(p^{±2ν}; p)_∞`.

Archimedean step: T2 `connection_formula`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open QOU.Core.QPochhammerPartialFractions MathlibExt.QPochhammerTheta

variable {p : ℂ}

/-- **Morita 2011, Theorem 1**, the connection formula. Here `s` is a value of `p^ν`, so that
`s² = p^{2ν}`, and `s²` is not an integral power of `p`.

Cited result: arxiv-1105.1998v3#theorem:1 -/
theorem connection_formula (hp : p ≠ 0) (hp1 : ‖p‖ < 1) {s x : ℂ} (hs : s ≠ 0)
    (hsp : NotPow p (s ^ 2)) (hx : x ≠ 0) :
    zInf p s x =
      1 / (qPochInf (s ^ 2)⁻¹ p * qPochInf p p) *
          (theta p (-(p ^ 2 * s ^ 2) / x) / theta p (-(p ^ 2 * s) / x)) *
          phi11 (p * s ^ 2) p x +
        1 / (qPochInf (s ^ 2) p * qPochInf p p) *
          (theta p (-(p ^ 2) / x) / theta p (-(p ^ 2 * s) / x)) *
          phi11 (p * (s ^ 2)⁻¹) p ((s ^ 2)⁻¹ * x) := by
  have h := (hasSum_f hp hp1 (pow_ne_zero 2 hs)
    (generic_of_norm_lt_one hp hp1 (pow_ne_zero 2 hs) hsp) (inv_ne_zero hx)).tsum_eq
  rw [zInf, f, h, K, K, inv_inv, inv_inv, div_inv_eq_mul,
    show -(p ^ 2 * (s ^ 2 * x⁻¹)) = -(p ^ 2 * s ^ 2) / x by ring,
    show -(p ^ 2 * x⁻¹) = -(p ^ 2) / x by ring]
  ring

end QOU.HahnExtonConnection
