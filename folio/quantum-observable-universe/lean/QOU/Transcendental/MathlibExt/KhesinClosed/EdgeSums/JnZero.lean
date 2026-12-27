import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.JnRight

/-!
# Crossing numbers and winding numbers add up over edges: `jn_zero`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 jn_zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma jn_zero {Y : Type*} (e e' : ℝ → Y) : jn e e' 0 = e 0 := by
  rw [jn_left _ _ (by norm_num), mul_zero]

end MathlibExt.KhesinClosed
