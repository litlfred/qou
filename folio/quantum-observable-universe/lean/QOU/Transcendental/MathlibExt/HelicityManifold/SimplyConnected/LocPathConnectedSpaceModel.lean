import QOU.Transcendental.MathlibExt.HelicityManifold.SimplyConnected.ExistsBallTarget

/-!
# Closed one-forms on a simply connected manifold are exact: `locPathConnectedSpace_model`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `locPathConnectedSpace_model`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A model with corners has small path connected sets. -/
lemma locPathConnectedSpace_model (I : ModelWithCorners ℝ E3 H) : LocallyPathConnectedSpace H := by
  haveI : LocallyPathConnectedSpace (range I) := I.convex_range.locPathConnectedSpace
  exact I.isClosedEmbedding.toIsEmbedding.toHomeomorph.isOpenEmbedding.locPathConnectedSpace

end

end MathlibExt.HelicityManifold
