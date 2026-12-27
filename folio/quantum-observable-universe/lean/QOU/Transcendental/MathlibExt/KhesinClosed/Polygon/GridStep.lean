import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon.GridMem

/-!
# Closed polygons and ladders with equal steps: `grid_step`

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

lemma grid_step {j : ℕ} (hj : j < K) : grid K (j + 1) - grid K j = 1 / K := by
  rw [grid_of_le hK hj, grid_of_le hK hj.le]; push_cast; ring

end grid

end

end MathlibExt.KhesinClosed
