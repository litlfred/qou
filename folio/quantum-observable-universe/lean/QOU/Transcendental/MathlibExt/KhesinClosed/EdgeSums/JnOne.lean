import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.JnZero

/-!
# Crossing numbers and winding numbers add up over edges: `jn_one`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 jn_one
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma jn_one {Y : Type*} (e e' : ℝ → Y) : jn e e' 1 = e' 1 := by
  rw [jn, if_neg (by norm_num)]; norm_num

end MathlibExt.KhesinClosed
