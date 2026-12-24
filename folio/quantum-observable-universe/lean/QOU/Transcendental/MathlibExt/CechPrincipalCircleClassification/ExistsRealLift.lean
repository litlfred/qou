import QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification.IsOpenCoverTorsorSectionCover
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExistsUniqueCechChern
import QOU.Transcendental.MathlibExt.ContSheafTorsor
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCocycleAlgebra
import QOU.Core.Cech.OpenColimitAlgebra

/-!
# `CechPrincipalCircleClassification`, step 5 of 9: `exists_realLift`

Split from `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_realLift
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace
open _root_.CentralExtension
open CentralExtension.CechGerbe
open StackGerbe

namespace CentralExtension.Cech


section ParacompactChernHom

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]


/-- Every `U(1)` cocycle on a paracompact Hausdorff space has a real lift on an open refinement. -/
theorem exists_realLift (x : CoverOneCocycle (contPresheaf X _root_.Circle) (IsOpenCover X)) :
    ∃ (𝒱 : Cover.{0} (⊤ : Opens X)) (_ : IsOpenCover X 𝒱) (ρ : 𝒱.Refines x.cov)
      (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱.obj),
      IsRealLift (pullOneCocycle x.cov.obj ρ.r ρ.f x.c) ξ := by
  obtain ⟨_, h, _⟩ := exists_unique_cechChern x.cov x.adm x.c
  exact h


end ParacompactChernHom
end CentralExtension.Cech
