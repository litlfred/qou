import QOU.Transcendental.MassTheory.HyperbolicNormalization

/-!
# `HyperbolicNormalization`, step 1 of 8: `distSq_coords`

Split from `QOU.Transcendental.MassTheory.HyperbolicNormalization` so that each module carries one archimedean step.
The file's overview is in `HyperbolicNormalization.lean`. Statement and proof unchanged.

Archimedean step: T3 distSq_coords
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- **Pythagorean coordinate expansion of the squared Euclidean distance** on
`H³`'s carrier: `dist p q² = (p₀−q₀)² + (p₁−q₁)² + (p₂−q₂)²`.  This turns a
Euclidean-sphere membership `‖p − O‖ = R` into a polynomial identity in the
coordinates, which is what the inversion-image computation consumes. -/
theorem distSq_coords (p q : E) :
    dist p q ^ 2 = (p 0 - q 0) ^ 2 + (p 1 - q 1) ^ 2 + (p 2 - q 2) ^ 2 := by
  rw [EuclideanSpace.dist_eq, Real.sq_sqrt (by positivity), Fin.sum_univ_three]
  simp only [Real.dist_eq, sq_abs]

end QOU.Archimedean
