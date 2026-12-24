import QOU.Transcendental.MathlibExt.CechChernClassH2.CechChernPull
import QOU.Transcendental.MathlibExt.CechChernClassH2

/-!
# `CechChernClassH2`, step 11 of 11: `cechChern_eq_one_iff`

Split from `QOU.Transcendental.MathlibExt.CechChernClassH2` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cechChern_eq_one_iff
-/

open CategoryTheory Opposite TopologicalSpace CentralExtension.CechGerbe

namespace CentralExtension

namespace Cech

variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}

variable (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

variable (𝒰 : Cover.{0} (⊤ : Opens X)) (h𝒰 : IsOpenCover X 𝒰)
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) 𝒰.obj)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒰.obj)
  (hξ : IsRealLift γ ξ)

/-- **`c₁ = 0` in `Ȟ²` iff `γ` has a real logarithm after refinement**: on some
open refinement, `γ = exp(iη)` for a real 1-cocycle `η`. -/
theorem cechChern_eq_one_iff :
    cechChern 𝒰 h𝒰 γ ξ hξ = cechClass 𝒰 h𝒰 TwoCocycle.one ↔
      ∃ (𝒲 : Cover.{0} (⊤ : Opens X)) (_ : IsOpenCover X 𝒲) (ρ : 𝒲.Refines 𝒰)
        (η : PresheafOfGroups.OneCocycle (contPresheaf X (Multiplicative ℝ)) 𝒲.obj),
        IsRealLift (pullOneCocycle 𝒰.obj ρ.r ρ.f γ) η.toOneCochain :=
  (expExtension X).cechObstruction_eq_one_iff isCoverDirected_open 𝒰 h𝒰 γ ξ hξ

end Cech

end CentralExtension
