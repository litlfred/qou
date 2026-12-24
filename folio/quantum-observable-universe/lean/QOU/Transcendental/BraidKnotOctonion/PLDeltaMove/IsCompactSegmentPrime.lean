import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.GaugeLeftLeOne

/-!
# `PLDeltaMove`, step 5 of 12: `isCompact_segment'`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 isCompact_segment'
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}

/-! ### Polygon facts used by the Δ-move -/

lemma isCompact_segment' (x y : E) : IsCompact (segment ℝ x y) := by
  rw [segment_eq_image]
  exact isCompact_Icc.image (((continuous_const.sub continuous_id).smul continuous_const).add
    (continuous_id.smul continuous_const))
end QOU.MathlibExt.PL
