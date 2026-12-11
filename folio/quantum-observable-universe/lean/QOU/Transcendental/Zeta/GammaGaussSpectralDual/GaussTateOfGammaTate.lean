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

/-!
# `gaussTate_of_gammaTate`

One link of `QOU.Transcendental.Zeta.GammaGaussSpectralDual`:
Rohrlich–Lang in spectral-dual form: `Γ` monomials against Gauss monomials.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 gaussTate_of_gammaTate
-/

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex
section Spectral
variable {F : Type*} [Field F] [Fintype F]

/-- The character exponent attached to an argument `a = r / N`: `r mod N`. -/
noncomputable def charIndex (N : ℕ) (a : ℚ) : ℕ := Int.toNat (⌊(N : ℚ) * a⌋ % (N : ℤ))

end Spectral
end QOU.Transcendental.Zeta.GammaGaussSpectralDual

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex
section Spectral
variable {F : Type*} [Field F] [Fintype F]

/-- The **Gauss monomial** `∏_a g(χ^{r_a}, ψ)^{m(a)}` attached to `m` at level `N`. -/
noncomputable def gaussMonomial (N : ℕ) (χ : MulChar F ℂ) (ψ : AddChar F ℂ) (m : Monomial) : ℂ :=
  m.prod fun a k => gaussSum (χ ^ charIndex N a) ψ ^ k

end Spectral
end QOU.Transcendental.Zeta.GammaGaussSpectralDual

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex
section Spectral
variable {F : Type*} [Field F] [Fintype F]

/-- The Gauss monomial is **of Tate type with weight `w`**: a root of unity times `q^w`. -/
def GaussTateType (N : ℕ) (χ : MulChar F ℂ) (ψ : AddChar F ℂ) (m : Monomial) (w : ℚ) : Prop :=
  ∃ ζ : ℂ, (∃ n : ℕ, 0 < n ∧ ζ ^ n = 1) ∧
    gaussMonomial N χ ψ m = ζ * (Fintype.card F : ℂ) ^ ((w : ℚ) : ℂ)

end Spectral
end QOU.Transcendental.Zeta.GammaGaussSpectralDual

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex
section Spectral
variable {F : Type*} [Field F] [Fintype F]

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

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-- **Rohrlich–Lang in dual form, the conditional half proved.** Under Stickelberger (cited) and
the balanced form of Rohrlich's conjecture (named, open): a level-`N` `Γ` monomial of Tate type
has a matching Gauss monomial of Tate type, for every finite field and character of order `N`.
The period side implies the spectral side; the converse is `DeligneKoblitzOgus`. -/
theorem gaussTate_of_gammaTate [StickelbergerTateType] [RohrlichBalancedForm]
    {F : Type} [Field F] [Fintype F] {N : ℕ} (hN : 0 < N) {χ : MulChar F ℂ}
    (hχ : orderOf χ = N) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) {m : Monomial}
    (hm : IsLevel N m) (h : ∃ w : ℚ, GammaTateType m w) :
    GaussTateType N χ ψ m (weight m 1) :=
  (StickelbergerTateType.tate_iff_balanced F N χ ψ hN hχ hψ m hm).mpr
    (RohrlichBalancedForm.balanced_of_tate N m hN hm h)

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
