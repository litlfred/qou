import QOU.Core.FiveTwoAngleStructure
import QOU.Transcendental.HyperbolicVolume.Angled.FiveTwoVolumeMax

/-!
# For `5₂` the largest smallest angle and the largest volume are at different points

On the polytope of `5₂` the smallest angle is at most `π / 4`, with equality only at
`(π/4, π/2, π/4)` in each tetrahedron (`QOU.Core.FiveTwoAngleStructure.eq_of_four_mul_eq`). The
angles of the hyperbolic structure are all acute, so that structure is another point. For the
figure-eight knot the two points agree.

Archimedean step: T2 fiveTwo_exists_angle_lt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.FiveTwoAngleStructure QOU.Archimedean.KnotComplementPoincare
open QOU.Archimedean.KnotComplementVolume

/-- **The hyperbolic structure of `5₂` has an angle below `π / 4`**, so it does not have the
largest smallest angle, which is `π / 4`. -/
theorem fiveTwo_exists_angle_lt : ∃ x, D52.angleOf x < Real.pi / 4 := by
  by_contra! h
  have e := congrFun (eq_of_four_mul_eq fiveTwo_volume_lt.1 h (by ring)) (0, 1)
  have h2 : D52.angleOf (0, 1) < Real.pi / 2 := fiveTwoShape_acute.2.1
  rw [e] at h2
  change 2 * (Real.pi / 4) < Real.pi / 2 at h2
  linarith

end QOU.HyperbolicVolume.Angled
