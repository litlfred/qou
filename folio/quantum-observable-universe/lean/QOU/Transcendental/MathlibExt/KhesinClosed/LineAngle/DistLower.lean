import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment
import QOU.Transcendental.MathlibExt.KhesinClosed.TwoCurves

/-!
# A curve turns around a point by a bounded angle: `dist_lower`

One step towards `exists_angle_le`; see `LineAngle.lean`.

Archimedean step: T3 dist_lower
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The distance from `p`, near the closest point. -/
lemma dist_lower {c d σ : ℝ} {E : E3} (hd : d ≤ ‖E‖) (h : c * |σ| ≤ ‖E‖ + d) :
    (2 * d + c * |σ|) / 4 ≤ ‖E‖ := by linarith

end MathlibExt.KhesinClosed
