import QOU.Transcendental.Zeta.GammaGaussSpectralDual.DeligneKoblitzOgusAtReflection
import QOU.Transcendental.Zeta.GammaGaussSpectralDual
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.NumberTheory.JacobiSum.Basic
import MathlibExt.BetaSystem
import MathlibExt.HasseDavenportTwo
import QOU.Core.HasseDavenportProduct

/-!
# `GammaGaussSpectralDual`, step 5 of 6: `gaussTate_of_gammaTate`

Split from `QOU.Transcendental.Zeta.GammaGaussSpectralDual` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaGaussSpectralDual.lean`, which holds step 1.

Archimedean step: T2 gaussTate_of_gammaTate
-/

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-- **Rohrlich–Lang in dual form, the conditional half proved.** Under Stickelberger (cited) and
the balanced form of Rohrlich's conjecture (named, open): a level-`N` `Γ` monomial of Tate type
has a matching Gauss monomial of Tate type, for every finite field and character of order `N`.
The period side implies the spectral side; the converse is
`gammaTate_of_gaussTate`. -/
theorem gaussTate_of_gammaTate [StickelbergerTateType] [RohrlichBalancedForm]
    {F : Type} [Field F] [Fintype F] {N : ℕ} (hN : 0 < N) {χ : MulChar F ℂ}
    (hχ : orderOf χ = N) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) {m : Monomial}
    (hm : IsLevel N m) (h : ∃ w : ℚ, GammaTateType m w) :
    GaussTateType N χ ψ m (weight m 1) :=
  (StickelbergerTateType.tate_iff_balanced F N χ ψ hN hχ hψ m hm).mpr
    (RohrlichBalancedForm.balanced_of_tate N m hN hm h)

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
