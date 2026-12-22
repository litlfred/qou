import QOU.Transcendental.MassTheory.IdealTetrahedronRegion
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.IntegralIoiHemisphereStrictMono

/-!
# `IdealTetrahedronRegion`, step 2 of 4: `chimney_subset_upperHalfSpace`

Split from `QOU.Transcendental.MassTheory.IdealTetrahedronRegion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 chimney_subset_upperHalfSpace
-/


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set


/-- **Every chimney sits in the upper half-space** -- with no hypothesis on the
base at all.

`Real.sqrt` is non-negative even where its argument is (so outside the disk the
floor degenerates to `z > 0`), which is exactly what makes this unconditional.
That is a genuine convenience of the `Real.sqrt` convention rather than an
accident: it means the region never silently escapes `H³`. -/
theorem chimney_subset_upperHalfSpace (T : Set (ℝ × ℝ)) (R : ℝ) :
    chimney T R ⊆ upperHalfSpace := by
  rintro p ⟨-, hz⟩
  exact lt_of_le_of_lt (Real.sqrt_nonneg _) hz


end QOU.Archimedean.HyperbolicVolume
