import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies

/-!
# Closed polygons and ladders with equal steps: `grid_zero`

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

/-- The times `j / K`. -/
def grid (K : ℕ) (j : ℕ) : ℝ := min 1 (j / K)

section grid

variable {K : ℕ} (hK : 0 < K)

lemma grid_zero : grid K 0 = 0 := by simp [grid]

end grid

end

end MathlibExt.KhesinClosed
