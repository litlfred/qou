import QOU.Transcendental.MathlibExt.CechChernClassH2.ExistsNthRootIffCocycle
import QOU.Transcendental.MathlibExt.CechChernClassH2

/-!
# `CechChernClassH2`, step 8 of 11: `cechChern_eq_toCech`

Split from `QOU.Transcendental.MathlibExt.CechChernClassH2` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cechChern_eq_toCech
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

/-- It is the image of `chernH2` under `H2 → Ȟ²`. -/
theorem cechChern_eq_toCech : cechChern 𝒰 h𝒰 γ ξ hξ = H2.toCech 𝒰 h𝒰 (chernH2 γ ξ hξ) := rfl

end Cech

end CentralExtension
