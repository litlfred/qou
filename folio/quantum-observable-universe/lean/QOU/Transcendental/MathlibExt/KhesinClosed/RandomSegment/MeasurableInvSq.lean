import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment.Det3MulTime

/-!
# A point and a random segment: `measurable_inv_sq`

One step towards `random_inv`; see `RandomSegment.lean`.

Archimedean step: T3 measurable_inv_sq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma measurable_inv_sq (E : E3) (t : ℝ) :
    Measurable fun w : E3 => ENNReal.ofReal (‖E - t • w‖⁻¹ ^ 2) := by fun_prop

end MathlibExt.KhesinClosed
