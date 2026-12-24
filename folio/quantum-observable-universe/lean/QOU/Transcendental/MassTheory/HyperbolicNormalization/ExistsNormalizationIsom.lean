import QOU.Transcendental.MassTheory.HyperbolicNormalization.ExistsNormalizationVerticalIsom

/-!
# `HyperbolicNormalization`, step 7 of 8: `exists_normalization_isom`

Split from `QOU.Transcendental.MassTheory.HyperbolicNormalization` so that each module carries one archimedean step.
The file's overview is in `HyperbolicNormalization.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_normalization_isom
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- **WALL-2 — full two-point normalization, INVERTIBLE form (DERIVED,
sorry-free).**  For ANY `x, y ∈ H³` there is a `dH`-isometry `Φ` with a
`dH`-isometry left inverse `Ψ` carrying both onto the z-axis.  The invertible
form; `exists_normalization` is its plain projection.  This is the interface the
WALL-5 minimiser-uniqueness reduction consumes. -/
theorem exists_normalization_isom {x y : E} (hx : x ∈ upperH) (hy : y ∈ upperH) :
    ∃ (Φ Ψ : E → E), ∃ (_ : IsDHIsometry Φ) (_ : IsDHIsometry Ψ),
      Function.LeftInverse Ψ Φ ∧ Φ x ∈ zAxis ∧ Φ y ∈ zAxis := by
  by_cases h : x 0 = y 0 ∧ x 1 = y 1
  · exact exists_normalization_vertical_isom hx hy h.1 h.2
  · refine exists_normalization_general_isom hx hy ?_
    rw [not_and_or] at h
    rcases h with h0 | h1
    · have hz : y 0 - x 0 ≠ 0 := sub_ne_zero.mpr (Ne.symm h0)
      have hpos : 0 < (y 0 - x 0) ^ 2 := by positivity
      nlinarith [sq_nonneg (y 1 - x 1)]
    · have hz : y 1 - x 1 ≠ 0 := sub_ne_zero.mpr (Ne.symm h1)
      have hpos : 0 < (y 1 - x 1) ^ 2 := by positivity
      nlinarith [sq_nonneg (y 0 - x 0)]

end QOU.Archimedean
