import QOU.Transcendental.MassTheory.HyperbolicNormalization.ExistsNormalizationIsom

/-!
# `HyperbolicNormalization`, step 8 of 8: `exists_normalization`

Split from `QOU.Transcendental.MassTheory.HyperbolicNormalization` so that each module carries one archimedean step.
The file's overview is in `HyperbolicNormalization.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_normalization
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- **WALL-2 — full two-point normalization to the z-axis (DERIVED, sorry-free).**
For ANY `x, y ∈ H³` there is a `dH`-isometry `Φ` carrying both `Φ x` and `Φ y`
onto the z-axis.  The shared-horizontal case reuses the single translation of
`exists_normalization_vertical`; the distinct-horizontal case is the boundary-
inversion construction of `exists_normalization_general`.  This is the geometric
reduction that carries geodesic uniqueness between two arbitrary points down to
the already-derived z-axis case (`dH_zpt`). -/
theorem exists_normalization {x y : E} (hx : x ∈ upperH) (hy : y ∈ upperH) :
    ∃ (Φ : E → E), ∃ _ : IsDHIsometry Φ, Φ x ∈ zAxis ∧ Φ y ∈ zAxis := by
  by_cases h : x 0 = y 0 ∧ x 1 = y 1
  · exact exists_normalization_vertical hx hy h.1 h.2
  · refine exists_normalization_general hx hy ?_
    rw [not_and_or] at h
    rcases h with h0 | h1
    · have hz : y 0 - x 0 ≠ 0 := sub_ne_zero.mpr (Ne.symm h0)
      have hpos : 0 < (y 0 - x 0) ^ 2 := by positivity
      nlinarith [sq_nonneg (y 1 - x 1)]
    · have hz : y 1 - x 1 ≠ 0 := sub_ne_zero.mpr (Ne.symm h1)
      have hpos : 0 < (y 1 - x 1) ^ 2 := by positivity
      nlinarith [sq_nonneg (y 0 - x 0)]

end QOU.Archimedean
