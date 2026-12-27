import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitFormula.FlipSector

/-!
# Resurgence of partial theta series: the limit formula at a rational point: `sector_mono`

A step of `LimitFormula`.

Archimedean step: T2 sector_mono
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The rational point `-1/(4N²r)`. -/
def flipRat (N : ℕ) (r : ℚ) : ℚ := -1 / (4 * N ^ 2 * r)

theorem sector_mono {δ δ' : ℝ} (h : δ' ≤ δ) : sector δ ⊆ sector δ' := fun _ hw =>
  ⟨hw.1, (mul_le_mul_of_nonneg_right h (norm_nonneg _)).trans hw.2⟩

end MathlibExt.PartialTheta
