import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.IsCoverDirectedIsOpenCover
import QOU.Transcendental.BraidKnotOctonion.CechSphereHemispheres
import MathlibExt.CechGoodRefinement

/-!
# `CechSphereComparison`, step 4 of 7: `hemiComputesCech_of_good`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereComparison` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hemiComputesCech_of_good
-/


namespace CentralExtension.Cech

open CategoryTheory TopologicalSpace CechGerbe
variable {X : Type} [TopologicalSpace X]


/-- **C2 reduced to one cover at a time.** If every open cover of `S²` has a
good refinement relative to the hemisphere cover, then C2 holds. -/
theorem hemiComputesCech_of_good (G : Type) [TopologicalSpace G] [CommGroup G]
    [IsTopologicalGroup G] [DiscreteTopology G]
    (hgood : ∀ 𝒱, SupForm.IsOpenCover 𝒱 →
      HasGoodRefinement (SupForm.IsOpenCover (X := S2)) (tetCover hemi) (contPresheaf S2 G) 𝒱) :
    HemiComputesCech G :=
  ⟨toCech_bijective_of_good (contPresheaf_comm (X := S2)) isCoverDirected_isOpenCover
    (tetCover hemi) hemi_isOpenCover hgood⟩

section Conditional

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

/-- Conditional on C2: `Ȟ²(S², G) ≃ G`. -/
noncomputable def sphereEquiv [h : HemiComputesCech G] :
    CechH2 (contPresheaf S2 G) (SupForm.IsOpenCover (X := S2)) ≃ G :=
  (Equiv.ofBijective _ h.bijective).symm.trans (h2EquivOfEmptyQuad tetCover_hemi hemi_no_quad)


end Conditional
end CentralExtension.Cech
