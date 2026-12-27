import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitAtZero.AbsSubCommSin

/-!
# Resurgence of partial theta series: the limit of the partial theta series at 0: `sector_im`

A step of `LimitAtZero`.

Archimedean step: T2 sector_im
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The sector `δ ‖w‖ ≤ Im w` around the vertical direction. -/
def sector (δ : ℝ) : Set ℂ := {w | w ≠ 0 ∧ δ * ‖w‖ ≤ w.im}

theorem sector_im {δ : ℝ} (hδ : 0 < δ) {w : ℂ} (hw : w ∈ sector δ) : 0 < w.im :=
  (mul_pos hδ (norm_pos_iff.2 hw.1)).trans_le hw.2

end MathlibExt.PartialTheta
