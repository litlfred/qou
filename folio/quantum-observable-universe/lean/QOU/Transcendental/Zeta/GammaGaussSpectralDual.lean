import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.NumberTheory.JacobiSum.Basic
import MathlibExt.BetaSystem
import MathlibExt.HasseDavenportTwo
import QOU.Core.HasseDavenportProduct
import QOU.Transcendental.Zeta.GammaGaussSpectralDual.GammaPowEqProdBeta
import QOU.Transcendental.Zeta.GammaGaussSpectralDual.IsAlgebraicExpPiRat
import QOU.Transcendental.Zeta.GammaGaussSpectralDual.IsAlgebraicSinPiRat
import QOU.Transcendental.Zeta.GammaGaussSpectralDual.DeligneKoblitzOgusAtReflection
import QOU.Transcendental.Zeta.GammaGaussSpectralDual.GaussTateOfGammaTate

/-!
# Rohrlich–Lang in spectral-dual form: `Γ` monomials against Gauss monomials

Archimedean step: T2 gammaTate_of_gaussTate
(Euler's Beta integral, Mathlib `Complex.Gamma_mul_Gamma_eq_betaIntegral`) and
T2 `QOU.Transcendental.Zeta.GammaGaussSpectralDual.deligneKoblitzOgusAt_reflection`
(Euler reflection, Mathlib `Real.Gamma_mul_Gamma_one_sub`).

## The pairing

For a level `N`, the Fermat curve `x^N + y^N = 1` carries, for each exponent vector, a motive
whose period over `ℂ` is a Beta / `Γ` monomial at rationals with denominator `N`, and whose
Frobenius eigenvalue at a prime `p ≡ 1 (mod N)` is the matching Jacobi / Gauss monomial
(Weil 1952). A monomial is recorded by `m : ℚ →₀ ℤ` (`BetaSystem.Monomial`); its
*weight* `w_m(t) = Σ_a m(a) ⟨t a⟩` is the Hodge type on the period side and the Stickelberger
exponent on the spectral side.

* **Spectral side (known).** The Gauss monomial is a root of unity times `q^w` exactly when `m`
  is balanced, i.e. `w_m` is constant on the units mod `N`. This is Stickelberger's theorem
  read through the Koblitz–Ogus criterion. Here it is the cited class
  `StickelbergerTateType`.
* **Period side, one direction (known).** If `m` is balanced, the `Γ` monomial is algebraic
  times `π^w` (Deligne, absolute Hodge cycles on Fermat varieties; Koblitz–Ogus). Here it is the
  cited class `DeligneKoblitzOgus`, and its reflection instance is *proved*:
  `deligneKoblitzOgusAt_reflection`.
* **Period side, other direction (open).** If the `Γ` monomial is algebraic times a rational
  power of `π`, then `m` is balanced. This follows from Rohrlich's conjecture (every
  multiplicative relation among `Γ` values at rationals, `π` and algebraic numbers comes from the
  standard relations) because the standard relations are balanced (Koblitz–Ogus); the
  reflection case is `BetaSystem.isBalanced_reflection`. Here it is the named
  conjecture `RohrlichBalancedForm`, with no instance.

So in dual form Rohrlich–Lang reads: *a `Γ` monomial is a period of Tate type exactly when the
matching Gauss monomial is a Frobenius eigenvalue of Tate type.* The spectral half is a
theorem; the period half is the conjecture.

The shared algebra is proved on both sides: `gamma_pow_eq_prod_beta` here and
`GaussSumSpectralDual.gauss_pow_eq_prod_jacobi` are both instances of
`BetaSystem.pow_eq_prod_mul`.

The multiplication relations are the named `HasseDavenportProduct` (spectral side, a theorem of
Hasse–Davenport 1934, not yet in Mathlib); the `Γ` side is Gauss's multiplication formula.
Its cases `n = 1` and `n = 2` (the twin of Legendre duplication) are proved here
(`hasseDavenportProduct_two`, from `MathlibExt.HasseDavenportTwo`), so the named statement
reduces to orders `n ≥ 3` (`hasseDavenportProduct_of_three_le`).

The other archimedean statements of this file are a chain of modules under
`GammaGaussSpectralDual/`, one each (`qou-lean-rules` §7e).
-/

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual

open BetaSystem Complex

/-! ## The Beta law and its telescoping on the period side -/

section Spectral

variable {F : Type*} [Field F] [Fintype F]

end Spectral

/-- **The converse direction, conditional on the cited theorems only.** Under Stickelberger and
Deligne / Koblitz–Ogus (both theorems in the literature, neither formalised): a Gauss monomial
of Tate type forces the `Γ` monomial to be of Tate type. -/
theorem gammaTate_of_gaussTate [StickelbergerTateType] [DeligneKoblitzOgus]
    {F : Type} [Field F] [Fintype F] {N : ℕ} (hN : 0 < N) {χ : MulChar F ℂ}
    (hχ : orderOf χ = N) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) {m : Monomial}
    (hm : IsLevel N m) (h : GaussTateType N χ ψ m (weight m 1)) :
    GammaTateType m (weight m 1) :=
  DeligneKoblitzOgus.tate_of_balanced N m hN hm
    ((StickelbergerTateType.tate_iff_balanced F N χ ψ hN hχ hψ m hm).mp h)

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
