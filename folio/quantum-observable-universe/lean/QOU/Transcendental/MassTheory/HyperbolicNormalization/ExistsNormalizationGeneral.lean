import QOU.Transcendental.MassTheory.HyperbolicNormalization.ExistsNormalizationGeneralIsom

/-!
# `HyperbolicNormalization`, step 5 of 8: `exists_normalization_general`

Split from `QOU.Transcendental.MassTheory.HyperbolicNormalization` so that each module carries one archimedean step.
The file's overview is in `HyperbolicNormalization.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_normalization_general
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- **WALL-2 — general (distinct-horizontal) two-point normalization (DERIVED,
sorry-free).**  The plain existence form, projecting the normalising map out of
`exists_normalization_general_isom`. -/
theorem exists_normalization_general {x y : E} (hx : x ∈ upperH) (hy : y ∈ upperH)
    (hne : 0 < (y 0 - x 0) ^ 2 + (y 1 - x 1) ^ 2) :
    ∃ (Φ : E → E), ∃ _ : IsDHIsometry Φ, Φ x ∈ zAxis ∧ Φ y ∈ zAxis := by
  obtain ⟨Φ, _Ψ, hΦ, _, _, hΦx, hΦy⟩ := exists_normalization_general_isom hx hy hne
  exact ⟨Φ, hΦ, hΦx, hΦy⟩

end QOU.Archimedean
