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
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.NegativeIntegerAlgebraic

open PowerSeries QOU.Infra.NegativePolylog

/-- **`ζ(−k)` over `ℚ`.** `riemannZeta (−k)` is the cast of the rational number
`coeff_{k+1}(h^{k+1} Li_{−k}(e^{−h}))`, the constant term of `Li_{−k}(e^{−h})`, computed in `ℚ⟦h⟧`. -/
theorem riemannZeta_neg_nat_eq_constTerm (k : ℕ) :
    riemannZeta (-k) = ((coeff (k + 1) (tower ℚ k) : ℚ) : ℂ) := by
  rw [tower_constTerm, riemannZeta_neg_nat_eq_bernoulli]
  push_cast
  ring

/-- The same comparison read in `ℂ⟦h⟧`: `riemannZeta (−k) = coeff_{k+1}(tower ℂ k)`. -/
theorem riemannZeta_neg_nat_eq_constTerm_complex (k : ℕ) :
    riemannZeta (-k) = coeff (k + 1) (tower ℂ k) := by
  rw [tower_constTerm, riemannZeta_neg_nat_eq_bernoulli]

/-- **`ζ(0)` from roots of unity.** For any `N > 0` and primitive `N`-th root of unity `ζ ∈ ℂ`,
`(N − 1) · riemannZeta 0 = Σ_{a=1}^{N−1} ζ^a/(1 − ζ^a)`, a finite sum of values of the rational
function `Li_0(z) = z/(1 − z)`. -/
theorem riemannZeta_zero_from_roots_of_unity (N : ℕ) (ζ : ℂ) (hN : 0 < N)
    (hζ : IsPrimitiveRoot ζ N) :
    ((N : ℂ) - 1) * riemannZeta 0 = ∑ a ∈ Finset.Ico 1 N, negPolylogValue ℂ 0 (ζ ^ a) := by
  rw [distributionRelation_zero ℂ N ζ hN hζ, riemannZeta_zero]
  simp

/-- **`ζ(−k)` from roots of unity, every `k`.** For any `N > 0` and primitive `N`-th root of unity
`ζ ∈ ℂ`, `(N^{k+1} − 1) · riemannZeta (−k) = Σ_{a=1}^{N−1} Li_{−k}(ζ^a)`, a finite sum of values
of the rational function `Li_{−k}(z) = z A_k(z)/(1 − z)^{k+1}`. The proof is the Bost–Connes
orthogonality (`distributionRelation`); no analytic continuation enters on the right. -/
theorem riemannZeta_neg_nat_from_roots_of_unity (k N : ℕ) (ζ : ℂ) (hN : 0 < N)
    (hζ : IsPrimitiveRoot ζ N) :
    ((N : ℂ) ^ (k + 1) - 1) * riemannZeta (-k) =
      ∑ a ∈ Finset.Ico 1 N, negPolylogValue ℂ k (ζ ^ a) := by
  rw [distributionRelation ℂ k N ζ hN hζ, riemannZeta_neg_nat_eq_bernoulli]

end QOU.Transcendental.Zeta.NegativeIntegerAlgebraic
