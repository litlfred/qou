import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.NumberTheory.JacobiSum.Basic
import MathlibExt.BetaSystem
import MathlibExt.HasseDavenportTwo
import QOU.Core.HasseDavenportProduct

/-!
# Rohrlich–Lang in spectral-dual form: `Γ` monomials against Gauss monomials

Archimedean step: T2 gamma_pow_eq_prod_beta (the marker formerly named `QOU.Transcendental.Zeta.GammaGaussSpectralDual.gamma_pow_eq_prod_beta`, now in the chain)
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

The other archimedean statements of this file are one per module in the `GammaGaussSpectralDual/` chain; import `QOU.Transcendental.Zeta.GammaGaussSpectralDual.GammaTateOfGaussTate` for all of them.
-/

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-! ## The Beta law and its telescoping on the period side -/

/-- **Telescoping on the period side**, as an instance of the abstract Beta system:
`Γ(a)^n = (∏_{k=1}^{n-1} B(a, k a)) · Γ(n a)` for `Re a > 0`. -/
theorem gamma_pow_eq_prod_beta (a : ℂ) (ha : 0 < a.re) (n : ℕ) (hn : 1 ≤ n) :
    Gamma a ^ n = (∏ k ∈ Finset.Ico 1 n, betaIntegral a (k • a)) * Gamma (n • a) := by
  refine pow_eq_prod_mul Gamma a (fun k => betaIntegral a (k • a)) n hn (fun k hk _ => ?_)
  have hk' : 0 < (k • a).re := by
    rw [nsmul_eq_mul, mul_re]; simp only [natCast_re, natCast_im, zero_mul, sub_zero]
    exact mul_pos (by exact_mod_cast hk) ha
  rw [Gamma_mul_Gamma_eq_betaIntegral ha hk', succ_nsmul', mul_comm]

/-! ## Monomials and the two sides -/

/-- The **`Γ` monomial** `∏_a Γ(⟨a⟩)^{m(a)}` (real, arguments reduced to `[0, 1)`). -/
noncomputable def gammaMonomial (m : Monomial) : ℝ :=
  m.prod fun a k => Real.Gamma ((Int.fract a : ℚ) : ℝ) ^ k

/-- The monomial lives at **level `N`**: every argument is `r / N` with `N ∤ r`. -/
def IsLevel (N : ℕ) (m : Monomial) : Prop :=
  ∀ a ∈ m.support, ∃ r : ℤ, a = (r : ℚ) / N ∧ ¬ (N : ℤ) ∣ r

/-- The `Γ` monomial is **of Tate type with weight `w`**: `π^{-w} ∏ Γ(⟨a⟩)^{m(a)}` is algebraic. -/
def GammaTateType (m : Monomial) (w : ℚ) : Prop :=
  IsAlgebraic ℚ (((gammaMonomial m / Real.pi ^ ((w : ℚ) : ℝ) : ℝ)) : ℂ)

/-- **Deligne / Koblitz–Ogus (cited theorem).** A balanced monomial at level `N` is of Tate type,
with weight its constant weight `w_m(1)`. Deligne, *Hodge cycles on abelian varieties*
(LNM 900, 1982), via Koblitz–Ogus (1979). Not formalised: it needs absolute Hodge cycles. -/
class DeligneKoblitzOgus : Prop where
  tate_of_balanced : ∀ (N : ℕ) (m : Monomial), 0 < N → IsLevel N m → IsBalanced N m →
    GammaTateType m (weight m 1)

/-- **Rohrlich's conjecture in balanced form (named conjecture, open).** If a `Γ` monomial at
level `N` is algebraic times a rational power of `π`, then the monomial is balanced. It follows
from Rohrlich's conjecture on relations among `Γ` values (Lang 1978), since the standard
relations are balanced. No instance. -/
class RohrlichBalancedForm : Prop where
  balanced_of_tate : ∀ (N : ℕ) (m : Monomial), 0 < N → IsLevel N m →
    (∃ w : ℚ, GammaTateType m w) → IsBalanced N m

end QOU.Transcendental.Zeta.GammaGaussSpectralDual

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex
section Spectral
variable {F : Type*} [Field F] [Fintype F]

/-- The character exponent attached to an argument `a = r / N`: `r mod N`. -/
noncomputable def charIndex (N : ℕ) (a : ℚ) : ℕ := Int.toNat (⌊(N : ℚ) * a⌋ % (N : ℤ))

/-- The **Gauss monomial** `∏_a g(χ^{r_a}, ψ)^{m(a)}` attached to `m` at level `N`. -/
noncomputable def gaussMonomial (N : ℕ) (χ : MulChar F ℂ) (ψ : AddChar F ℂ) (m : Monomial) : ℂ :=
  m.prod fun a k => gaussSum (χ ^ charIndex N a) ψ ^ k

/-- The Gauss monomial is **of Tate type with weight `w`**: a root of unity times `q^w`. -/
def GaussTateType (N : ℕ) (χ : MulChar F ℂ) (ψ : AddChar F ℂ) (m : Monomial) (w : ℚ) : Prop :=
  ∃ ζ : ℂ, (∃ n : ℕ, 0 < n ∧ ζ ^ n = 1) ∧
    gaussMonomial N χ ψ m = ζ * (Fintype.card F : ℂ) ^ ((w : ℚ) : ℂ)

/-- **Stickelberger, Tate-type form (cited theorem).** For `χ` of exact order `N` on `𝔽_q`
(so `q ≡ 1 mod N`) and `ψ` primitive, a level-`N` Gauss monomial is a root of unity times
`q^{w_m(1)}` exactly when `m` is balanced. Stickelberger (1890) factors the Gauss sums into prime
ideals with exponents `⟨t a⟩`; Koblitz–Ogus read the balance condition off it. Not formalised:
Mathlib has no Stickelberger theorem. -/
class StickelbergerTateType : Prop where
  tate_iff_balanced : ∀ (F : Type) [Field F] [Fintype F] (N : ℕ) (χ : MulChar F ℂ)
    (ψ : AddChar F ℂ), 0 < N → orderOf χ = N → ψ.IsPrimitive → ∀ m : Monomial, IsLevel N m →
    (GaussTateType N χ ψ m (weight m 1) ↔ IsBalanced N m)

end Spectral
end QOU.Transcendental.Zeta.GammaGaussSpectralDual
