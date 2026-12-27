import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges.BentZero

/-!
# Edges in general position: `bent_one`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 bent_one
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma bent_one (p m q : R3) : bent p m q 1 = q := by
  rw [bent_of_ge (by norm_num)]; norm_num

end MathlibExt.KhesinClosed
