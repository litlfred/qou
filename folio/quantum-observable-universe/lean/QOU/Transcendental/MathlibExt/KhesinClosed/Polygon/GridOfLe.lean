import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon.GridZero

/-!
# Closed polygons and ladders with equal steps: `grid_of_le`

One step towards `ladder_le`; see `Polygon.lean`.

Archimedean step: T1 the integer part of a real number
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
  MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

noncomputable section

section grid

variable {K : ℕ} (hK : 0 < K)
include hK

lemma grid_of_le {j : ℕ} (hj : j ≤ K) : grid K j = j / K :=
  min_eq_right ((div_le_one (Nat.cast_pos.2 hK)).2 (Nat.cast_le.2 hj))

end grid

end

end MathlibExt.KhesinClosed
