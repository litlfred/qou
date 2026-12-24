import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.CechClassOneEq
import QOU.Transcendental.BraidKnotOctonion.CechSphereHemispheres
import MathlibExt.CechGoodRefinement

/-!
# `CechSphereComparison`, step 3 of 7: `isCoverDirected_isOpenCover`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereComparison` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isCoverDirected_isOpenCover
-/


namespace CentralExtension.Cech

open CategoryTheory TopologicalSpace CechGerbe
variable {X : Type} [TopologicalSpace X]


/-- Open covers of `⊤ : Opens X` form a directed system. -/
theorem isCoverDirected_isOpenCover : IsCoverDirected (SupForm.IsOpenCover (X := X)) :=
  fun 𝒱 𝒲 h𝒱 h𝒲 => ⟨Cover.inf 𝒱 𝒲, isOpenCover_inf 𝒱 𝒲 h𝒱 h𝒲,
    ⟨Cover.infLeft 𝒱 𝒲⟩, ⟨Cover.infRight 𝒱 𝒲⟩⟩


end CentralExtension.Cech
