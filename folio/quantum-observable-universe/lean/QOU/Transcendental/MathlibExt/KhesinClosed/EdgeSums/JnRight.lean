import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.JnLeft

/-!
# Crossing numbers and winding numbers add up over edges: `jn_right`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 jn_right
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma jn_right {Y : Type*} {e e' : ℝ → Y} (he : e 1 = e' 0) {s : ℝ} (h : 1 / 2 ≤ s) :
    jn e e' s = e' (2 * s - 1) := by
  rcases h.lt_or_eq with h | rfl
  · exact if_neg (not_le.2 h)
  · rw [jn_left _ _ le_rfl]; norm_num [he]

end MathlibExt.KhesinClosed
