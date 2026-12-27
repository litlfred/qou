import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords.VolumeCritical

/-!
# Almost every chord from a point crosses a disc transversally: `det3_zero_right`

One step towards `critical`; see `GeneralChords.lean`.

Archimedean step: T2 det3_zero_right
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma det3_zero_right (p q : R3) : det3 p q 0 = 0 := by simp [det3_expand]

end MathlibExt.KhesinClosed
