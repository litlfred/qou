import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.DerivVseg

/-!
# `HyperbolicGeodesicZAxis`, step 16 of 25: `norm_deriv_vseg`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 norm_deriv_vseg
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- The Euclidean norm of the segment's velocity: `‖γ'(t)‖ = f(t)·|log b − log a|`. -/
theorem norm_deriv_vseg (a b t : ℝ) :
    ‖deriv (vseg a b) t‖ = heightProfile a b t * |Real.log b - Real.log a| := by
  rw [deriv_vseg, EuclideanSpace.norm_single, Real.norm_eq_abs, abs_mul,
    abs_of_pos (heightProfile_pos a b t), mul_comm]

end QOU.Archimedean
