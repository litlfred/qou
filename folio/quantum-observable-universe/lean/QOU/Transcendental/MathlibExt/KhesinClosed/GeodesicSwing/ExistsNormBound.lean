import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing.LintegralPiecesLe
import MathlibExt.CurvePieces.Times

/-!
# A shortest geodesic turns around a point by a bounded angle: `exists_norm_bound`

One step towards `swing_geodesic`; see `GeodesicSwing.lean`.

Archimedean step: T2 exists_norm_bound
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

local infixl:74 " ⨯₃ " => crossProduct

lemma exists_norm_bound {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [ProperSpace V]
    [NormedAddCommGroup W] {g : V → W} (hg : Continuous g) (R : ℝ) :
    ∃ P : ℝ, ∀ x ∈ Metric.closedBall (0 : V) R, ‖g x‖ ≤ P :=
  (isCompact_closedBall (0 : V) R).exists_bound_of_continuousOn hg.continuousOn

end

end MathlibExt.KhesinClosed
