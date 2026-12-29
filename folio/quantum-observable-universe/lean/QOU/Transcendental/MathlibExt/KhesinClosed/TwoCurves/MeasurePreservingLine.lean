import QOU.Transcendental.MathlibExt.KhesinClosed.TwoCurves.ComparStraight

/-!
# The absolute Gauss integral of two short, almost straight curves: `measurePreserving_line`

One step towards `lintegral_two_curves`; see `TwoCurves.lean`.

Archimedean step: T3 measurePreserving_line
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

lemma measurePreserving_line {ε : ℝ} (hε : ε = 1 ∨ ε = -1) (t : ℝ) :
    MeasurePreserving (fun r : ℝ => t + ε * r) volume volume := by
  rcases hε with rfl | rfl
  · simpa using measurePreserving_add_left volume t
  · have := (measurePreserving_add_left volume t).comp
      (Measure.measurePreserving_neg (volume : Measure ℝ))
    simpa [Function.comp_def] using this

end MathlibExt.KhesinClosed
