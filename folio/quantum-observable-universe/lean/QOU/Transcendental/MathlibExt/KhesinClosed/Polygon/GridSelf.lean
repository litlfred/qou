import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon.GridOfLe

/-!
# Closed polygons and ladders with equal steps: `grid_self`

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

lemma grid_self : grid K K = 1 := by
  rw [grid_of_le hK le_rfl, div_self (Nat.cast_pos.2 hK).ne']

end grid

end

end MathlibExt.KhesinClosed
