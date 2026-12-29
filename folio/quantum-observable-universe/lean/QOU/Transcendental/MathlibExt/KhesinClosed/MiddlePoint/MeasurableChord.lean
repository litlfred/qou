import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePoint.ContinuousChord

/-!
# The choice of the middle points: `measurable_chord`

One step towards `exists_middle`; see `MiddlePoint.lean`.

Archimedean step: T2 measurable_chord
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set

namespace MathlibExt.KhesinClosed

noncomputable section

lemma measurable_chord {Z : Type*} [MeasurableSpace Z] {u m v : Z → R3} (hu : Measurable u)
    (hm : Measurable m) (hv : Measurable v) (t : ℝ) :
    Measurable fun z => chord (u z) (m z) (v z) t := by
  unfold chord jn sg
  split_ifs
  · exact hu.add ((hm.sub hu).const_smul (2 * t))
  · exact hm.add ((hv.sub hm).const_smul (2 * t - 1))

end

end MathlibExt.KhesinClosed
