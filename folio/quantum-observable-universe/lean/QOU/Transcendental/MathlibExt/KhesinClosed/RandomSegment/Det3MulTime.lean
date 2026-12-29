import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment.Det3SubSmul

/-!
# A point and a random segment: `det3_mul_time`

One step towards `random_inv`; see `RandomSegment.lean`.

Archimedean step: T3 det3_mul_time
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma det3_mul_time (E v w : E3) (t : ℝ) : t * det3 (E - t • w) v w = -det3 E v (E - t • w) := by
  simp only [det3_expand, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring

end MathlibExt.KhesinClosed
