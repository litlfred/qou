import QOU.Transcendental.MathlibExt.KhesinClosed.PairNumerator.AbsDet3Le

/-!
# The volume spanned by the difference of two curves and their velocities: `abs_det3_le'`

One step towards `det_other`; see `PairNumerator.lean`.

Archimedean step: T2 abs_det3_le'
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open QOU.FluidDynamics.KhesinHelicityR3
local infixl:74 " ⨯₃ " => crossProduct

lemma abs_det3_le' (a b c : E3) : |det3 a b c| ≤ 6 * (‖a‖ * ‖b‖ * ‖c‖) := by
  refine (abs_det3_le a b c).trans ?_
  have := mul_le_mul_of_nonneg_right (norm_cross_le a b) (norm_nonneg c)
  linarith

end MathlibExt.KhesinClosed
