import QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification.ExistsRealLift
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExistsUniqueCechChern
import QOU.Transcendental.MathlibExt.ContSheafTorsor
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCocycleAlgebra
import QOU.Core.Cech.OpenColimitAlgebra

/-!
# `CechPrincipalCircleClassification`, step 6 of 9: `isChernOf_of_lift`

Split from `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isChernOf_of_lift
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace
open _root_.CentralExtension
open CentralExtension.CechGerbe
open StackGerbe

namespace CentralExtension.Cech


section ParacompactChernHom

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]


/-- **One lift decides the class**: the class computed by any single real lift is the Chern class. -/
theorem isChernOf_of_lift (x : CoverOneCocycle (contPresheaf X _root_.Circle) (IsOpenCover X))
    {𝒱 : Cover.{0} (⊤ : Opens X)} (h𝒱 : IsOpenCover X 𝒱) (ρ : 𝒱.Refines x.cov)
    (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱.obj)
    (hξ : IsRealLift (pullOneCocycle x.cov.obj ρ.r ρ.f x.c) ξ)
    {c : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)}
    (hc : c = cechChern 𝒱 h𝒱 _ ξ hξ) : IsChernOf X x c := by
  obtain ⟨d, -, hd⟩ := exists_unique_cechChern x.cov x.adm x.c
  intro 𝒲 h𝒲 σ η hη
  rw [hc, hd 𝒱 h𝒱 ρ ξ hξ, hd 𝒲 h𝒲 σ η hη]


end ParacompactChernHom
end CentralExtension.Cech
