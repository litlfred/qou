import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon.GridLt

/-!
# Closed polygons and ladders with equal steps: `exists_step`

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

/-- Every time is in a step. -/
lemma exists_step {s : ℝ} (h0 : 0 ≤ s) (h1 : s < 1) : ∃ j < K, grid K j ≤ s ∧
    s < grid K (j + 1) := by
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  have h2 : 0 ≤ s * K := by positivity
  have h3 : ⌊s * K⌋₊ < K := (Nat.floor_lt h2).2 (by nlinarith)
  refine ⟨⌊s * K⌋₊, h3, ?_, ?_⟩
  · rw [grid_of_le hK h3.le, div_le_iff₀ hKr]; exact Nat.floor_le h2
  · rw [grid_of_le hK h3, lt_div_iff₀ hKr]; push_cast; exact Nat.lt_floor_add_one _

end grid

end

end MathlibExt.KhesinClosed
