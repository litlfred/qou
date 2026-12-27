import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds.ExistsLower

/-!
# Uniform bounds for the solutions of the geodesic equation: `two_le`

One step towards `lintegral_two_geodesics`; see `GeodesicBounds.lean`.

Archimedean step: T3 two_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal MathlibExt.AsymptoticLinking

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

omit [FiniteDimensional ℝ E] in
lemma two_le (T : E →L[ℝ] E →L[ℝ] ℝ) (v w : E) : |T v w| ≤ ‖T‖ * ‖v‖ * ‖w‖ := T.le_opNorm₂ v w

end general

end MathlibExt.KhesinClosed
