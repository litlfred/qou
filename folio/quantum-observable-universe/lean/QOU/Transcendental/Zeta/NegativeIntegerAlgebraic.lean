import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import MathlibExt.NegativePolylogRational

/-!
# `ζ(−k)` is the constant term of a rational function at `q = e^{−h}`

**Human-readable statement** (semantic equivalent required by the owner ruling of 2026-11-28):

> For every natural number `k`, Mathlib's `riemannZeta (−k)` equals the `h⁰` coefficient of the
> Laurent expansion of the rational function `Li_{−k}(q) = q A_k(q)/(1 − q)^{k+1}` at
> `q = e^{−h}`, where `A_k` is the Eulerian numerator polynomial. That coefficient is computed
> over `ℚ`, by formal power series alone, in `MathlibExt.NegativePolylogRational`.

So the value of `ζ` at each negative integer, which Mathlib reaches through analytic continuation
of the Hurwitz zeta function, is already determined in `ℚ(q) ⊂ ℚ((h))`. This module is only the
one-line comparison with Mathlib's `riemannZeta_neg_nat_eq_bernoulli`; it sits behind the
transcendental boundary because `riemannZeta` is an analytic object. It says nothing about the
critical strip.

Archimedean step: T2 `riemannZeta_neg_nat_eq_constTerm`. The remaining 3 statement(s) of this file are one per module in the `NegativeIntegerAlgebraic/` chain; import `QOU.Transcendental.Zeta.NegativeIntegerAlgebraic.RiemannZetaNegNatFromRootsOfUnity` for all of them.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.NegativeIntegerAlgebraic

open PowerSeries NegativePolylog

/-- **`ζ(−k)` over `ℚ`.** `riemannZeta (−k)` is the cast of the rational number
`coeff_{k+1}(h^{k+1} Li_{−k}(e^{−h}))`, the constant term of `Li_{−k}(e^{−h})`, computed in `ℚ⟦h⟧`. -/
theorem riemannZeta_neg_nat_eq_constTerm (k : ℕ) :
    riemannZeta (-k) = ((coeff (k + 1) (tower ℚ k) : ℚ) : ℂ) := by
  rw [tower_constTerm, riemannZeta_neg_nat_eq_bernoulli]
  push_cast
  ring

end QOU.Transcendental.Zeta.NegativeIntegerAlgebraic
