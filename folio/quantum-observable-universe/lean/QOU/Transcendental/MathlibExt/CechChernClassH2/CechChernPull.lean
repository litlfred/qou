import QOU.Transcendental.MathlibExt.CechChernClassH2.CechChernIndepLift
import QOU.Transcendental.MathlibExt.CechChernClassH2

/-!
# `CechChernClassH2`, step 10 of 11: `cechChern_pull`

Split from `QOU.Transcendental.MathlibExt.CechChernClassH2` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cechChern_pull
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

/-- **Cover independence**: pulling back to an open refinement gives the same class. -/
theorem cechChern_pull (𝒱 : Cover.{0} (⊤ : Opens X)) (h𝒱 : IsOpenCover X 𝒱)
    (ρ : 𝒱.Refines 𝒰) :
    cechChern 𝒱 h𝒱 (pullOneCocycle 𝒰.obj ρ.r ρ.f γ) (pullOneCochain 𝒰.obj ρ.r ρ.f ξ)
        (fun j j' _ a b => hξ (ρ.r j) (ρ.r j') (a ≫ ρ.f j) (b ≫ ρ.f j')) =
      cechChern 𝒰 h𝒰 γ ξ hξ :=
  (expExtension X).cechObstruction_pull 𝒰 h𝒰 γ ξ hξ 𝒱 h𝒱 ρ

end Cech

end CentralExtension
