import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing.TurnJSmul

/-!
# A shortest geodesic turns around a point by a bounded angle: `turnJ_zero`

One step towards `swing_geodesic`; see `GeodesicSwing.lean`.

Archimedean step: T2 turnJ_zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

local infixl:74 " ⨯₃ " => crossProduct

lemma turnJ_zero (E : R3) : turnJ E 0 = 0 := by simp [turnJ]

end

end MathlibExt.KhesinClosed
