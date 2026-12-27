import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges.BentOfGe

/-!
# Edges in general position: `bent_zero`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 bent_zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma bent_zero (p m q : R3) : bent p m q 0 = p := by
  rw [bent_of_le (by norm_num)]; simp

end MathlibExt.KhesinClosed
