import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges.BentOne

/-!
# Edges in general position: `bent_half`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 bent_half
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma bent_half (p m q : R3) : bent p m q (1 / 2) = m := by
  rw [bent_of_le le_rfl]; norm_num

end MathlibExt.KhesinClosed
