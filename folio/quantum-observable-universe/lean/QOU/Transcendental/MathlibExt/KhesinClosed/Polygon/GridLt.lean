import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon.GridStep

/-!
# Closed polygons and ladders with equal steps: `grid_lt`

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

lemma grid_lt {j : ℕ} (hj : j < K) : grid K j < grid K (j + 1) := by
  have h1 := grid_step hK hj
  have : (0 : ℝ) < 1 / K := by have := (Nat.cast_pos (α := ℝ)).2 hK; positivity
  linarith

end grid

end

end MathlibExt.KhesinClosed
