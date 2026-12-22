import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereHemispheres
import MathlibExt.CechGoodRefinement

/-!
# `CechSphereComparison`, step 2 of 7: `cechClass_one_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereComparison` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cechClass_one_eq
-/


namespace CentralExtension.Cech

open CategoryTheory TopologicalSpace CechGerbe
variable {X : Type} [TopologicalSpace X]


/-- Any two open covers have the same trivial class in `Ȟ²`. -/
theorem cechClass_one_eq {G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    (𝒰 𝒱 : Cover.{0} (⊤ : Opens X)) (h𝒰 : SupForm.IsOpenCover 𝒰) (h𝒱 : SupForm.IsOpenCover 𝒱) :
    cechClass (Cov := SupForm.IsOpenCover (X := X)) 𝒰 h𝒰
        (TwoCocycle.one : TwoCocycle 𝒰.obj (contPresheaf X G)) =
      cechClass 𝒱 h𝒱 TwoCocycle.one := by
  rw [← cechClass_one_pull 𝒰 (Cover.inf 𝒰 𝒱) h𝒰 (isOpenCover_inf 𝒰 𝒱 h𝒰 h𝒱) (Cover.infLeft 𝒰 𝒱),
    ← cechClass_one_pull 𝒱 (Cover.inf 𝒰 𝒱) h𝒱 (isOpenCover_inf 𝒰 𝒱 h𝒰 h𝒱) (Cover.infRight 𝒰 𝒱)]

/-- **Step C2** (proved as an instance in `CechSphereGood`). The
four-hemisphere cover computes the full open-cover colimit `Ȟ²(S², G)`: the
canonical map from `H²` of the cover to `Ȟ²` is a bijection. -/
class HemiComputesCech (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
    [DiscreteTopology G] : Prop where
  bijective : Function.Bijective
    (H2.toCech (Cov := SupForm.IsOpenCover (X := S2)) (tetCover hemi) hemi_isOpenCover :
      H2 (tetCover hemi).obj (contPresheaf S2 G) → CechH2 (contPresheaf S2 G) (SupForm.IsOpenCover (X := S2)))


end CentralExtension.Cech
