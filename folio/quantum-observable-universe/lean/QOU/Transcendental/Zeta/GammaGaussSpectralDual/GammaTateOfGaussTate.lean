import QOU.Transcendental.Zeta.GammaGaussSpectralDual.GaussTateOfGammaTate
import QOU.Transcendental.Zeta.GammaGaussSpectralDual
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.NumberTheory.JacobiSum.Basic
import MathlibExt.BetaSystem
import MathlibExt.HasseDavenportTwo
import QOU.Core.HasseDavenportProduct

/-!
# `GammaGaussSpectralDual`, step 6 of 6: `gammaTate_of_gaussTate`

Split from `QOU.Transcendental.Zeta.GammaGaussSpectralDual` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaGaussSpectralDual.lean`, which holds step 1.

Archimedean step: T2 gammaTate_of_gaussTate
-/

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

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
