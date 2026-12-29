import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePoint.ChordMem

/-!
# The choice of the middle points: `continuous_chord`

One step towards `exists_middle`; see `MiddlePoint.lean`.

Archimedean step: T2 continuous_chord
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set

namespace MathlibExt.KhesinClosed

noncomputable section

lemma continuous_chord (u m v : R3) : Continuous (chord u m v) := by
  unfold chord jn sg
  refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const fun t ht => ?_
  rw [ht]; norm_num

end

end MathlibExt.KhesinClosed
