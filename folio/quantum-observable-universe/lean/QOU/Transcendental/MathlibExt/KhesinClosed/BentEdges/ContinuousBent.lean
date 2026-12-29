import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords
import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo
import MathlibExt.CurvePieces.Bent

/-!
# Edges in general position: `continuous_bent`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 continuous_bent
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma continuous_bent (p m q : R3) : Continuous (bent p m q) :=
  Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const fun t ht => by
    rw [ht]; norm_num

end MathlibExt.KhesinClosed
