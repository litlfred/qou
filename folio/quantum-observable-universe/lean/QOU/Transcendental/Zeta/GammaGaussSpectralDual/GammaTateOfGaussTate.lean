import QOU.Transcendental.Zeta.GammaGaussSpectralDual.GaussTateOfGammaTate
import QOU.Transcendental.Zeta.GammaGaussSpectralDual.GammaTateTypeOfIsBalanced
import QOU.Transcendental.Zeta.GammaGaussSpectralDual.IsBalancedOfGaussTateType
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

/-- **The converse direction, unconditional.** Let `F` have characteristic `p ≡ 1 (mod N)`. A
level-`N` Gauss monomial of Tate type over `F` forces the `Γ` monomial to be of Tate type:
Stickelberger's theorem makes the monomial balanced (`isBalanced_of_gaussTateType`), and the
Koblitz–Ogus criterion applies (`gammaTateType_of_isBalanced`). -/
theorem gammaTate_of_gaussTate {F : Type*} [Field F] [Fintype F] (p : ℕ) [Fact p.Prime] [CharP F p]
    {N : ℕ} (hN : 0 < N) (hpN : p ≡ 1 [MOD N]) {χ : MulChar F ℂ} (hχ : orderOf χ = N)
    {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) {m : Monomial} (hm : IsLevel N m)
    (h : GaussTateType N χ ψ m (weight m 1)) : GammaTateType m (weight m 1) :=
  haveI : NeZero N := ⟨hN.ne'⟩
  gammaTateType_of_isBalanced hm (isBalanced_of_gaussTateType p hpN hχ hψ hm h)

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
