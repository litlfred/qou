import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivCechClass
import QOU.Transcendental.BraidKnotOctonion.CechSphereHemispheres
import MathlibExt.CechGoodRefinement

/-!
# `CechSphereComparison`, step 6 of 7: `sphereEquiv_eq_one_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereComparison` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sphereEquiv_eq_one_iff
-/


namespace CentralExtension.Cech

open CategoryTheory TopologicalSpace CechGerbe
variable {X : Type} [TopologicalSpace X]

section Conditional

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]


theorem sphereEquiv_eq_one_iff [HemiComputesCech G] (𝒰 : Cover.{0} (⊤ : Opens S2))
    (h𝒰 : SupForm.IsOpenCover 𝒰) (x : CechH2 (contPresheaf S2 G) (SupForm.IsOpenCover (X := S2))) :
    sphereEquiv x = 1 ↔ x = cechClass 𝒰 h𝒰 TwoCocycle.one := by
  rw [cechClass_one_eq 𝒰 (tetCover hemi) h𝒰 hemi_isOpenCover]
  have h1 : sphereEquiv (cechClass (Cov := SupForm.IsOpenCover (X := S2)) (tetCover hemi)
      hemi_isOpenCover (TwoCocycle.one : TwoCocycle hemi (contPresheaf S2 G))) = 1 := by
    rw [sphereEquiv_cechClass]; exact deg_one tetCover_hemi
  rw [← h1]
  exact sphereEquiv.injective.eq_iff


end Conditional
end CentralExtension.Cech
