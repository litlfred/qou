import QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExistsUniqueCechChern
import QOU.Transcendental.MathlibExt.ContSheafTorsor
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCocycleAlgebra
import QOU.Core.Cech.OpenColimitAlgebra

/-!
# `CechPrincipalCircleClassification`, step 2 of 9: `toOneCocycle_transition_cocycleSection`

Split from `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 toOneCocycle_transition_cocycleSection
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace
open _root_.CentralExtension
open CentralExtension.CechGerbe
open StackGerbe

namespace CentralExtension.Cech


section SheafTorsorClassification

variable (X : Type) [TopologicalSpace X]
variable (G : Type) [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
variable {X G}


/-- Transition cocycle of the canonical sections `cocycleSection` of `contTorsor h𝒰 γ` recovers `γ`. -/
theorem toOneCocycle_transition_cocycleSection {𝒰 : Cover.{0} (⊤ : Opens X)}
    (h𝒰 : IsOpenCover X 𝒰) (γ : PresheafOfGroups.OneCocycle (contPresheaf X G) 𝒰.obj) :
    toOneCocycle (transition (contTorsor h𝒰 γ) (cocycleSection (ofOneCocycle γ))) = γ := by
  apply oneCocycle_ext'
  ext i j V a b
  exact torsorQuot_eq (contTorsor h𝒰 γ)
    (contTorsor_transition h𝒰 γ i j a b).symm


end SheafTorsorClassification
end CentralExtension.Cech
