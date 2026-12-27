import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing.ExistsGeoSep

/-!
# A shortest geodesic turns around a point by a bounded angle: `turnJ_smul`

One step towards `swing_geodesic`; see `GeodesicSwing.lean`.

Archimedean step: T2 turnJ_smul
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

local infixl:74 " ⨯₃ " => crossProduct

lemma turnJ_smul {L : ℝ} (hL : 0 ≤ L) (E v : R3) :
    turnJ E (L • v) = ENNReal.ofReal L * turnJ E v := by
  rw [turnJ, turnJ, map_smul, norm_smul, norm_smul, Real.norm_of_nonneg hL, mul_add, mul_div_assoc,
    ENNReal.ofReal_mul hL, ENNReal.ofReal_mul hL, mul_assoc]

end

end MathlibExt.KhesinClosed
