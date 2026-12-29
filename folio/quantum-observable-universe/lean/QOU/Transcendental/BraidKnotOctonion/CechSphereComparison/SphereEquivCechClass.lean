import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.HemiComputesCechOfGood
import QOU.Transcendental.BraidKnotOctonion.CechSphereHemispheres
import MathlibExt.CechGoodRefinement

/-!
# `CechSphereComparison`, step 5 of 7: `sphereEquiv_cechClass`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereComparison` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sphereEquiv_cechClass
-/


namespace CentralExtension.Cech

open CategoryTheory TopologicalSpace CechGerbe
variable {X : Type} [TopologicalSpace X]

section Conditional

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]


theorem sphereEquiv_cechClass [HemiComputesCech G] (c : TwoCocycle hemi (contPresheaf S2 G)) :
    sphereEquiv (cechClass (Cov := SupForm.IsOpenCover (X := S2)) (tetCover hemi) hemi_isOpenCover c) =
      deg tetCover_hemi c.toTwoCochain := by
  have : cechClass (Cov := SupForm.IsOpenCover (X := S2)) (tetCover hemi) hemi_isOpenCover c =
      H2.toCech (tetCover hemi) hemi_isOpenCover c.class := rfl
  rw [this]
  simp only [sphereEquiv]
  erw [Equiv.trans_apply, Equiv.ofBijective_symm_apply_apply]
  rfl


end Conditional
end CentralExtension.Cech
