import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.NormDerivVseg

/-!
# `HyperbolicGeodesicZAxis`, step 17 of 25: `hypSpeed_vseg_eq`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 hypSpeed_vseg_eq
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- **The vertical segment has constant hyperbolic speed** `|log b − log a|`: the
height factor `f(t)` cancels between `‖γ'‖` and `z`. -/
theorem hypSpeed_vseg_eq (a b t : ℝ) :
    ‖deriv (vseg a b) t‖ / (vseg a b t) 2 = |Real.log b - Real.log a| := by
  rw [norm_deriv_vseg, vseg_height, mul_comm,
    mul_div_assoc, div_self (ne_of_gt (heightProfile_pos a b t)), mul_one]

end QOU.Archimedean
