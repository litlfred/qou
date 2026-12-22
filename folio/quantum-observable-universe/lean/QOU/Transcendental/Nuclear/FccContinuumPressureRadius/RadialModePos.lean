import QOU.Transcendental.Nuclear.FccContinuumPressureRadius.RadialModeNode
import QOU.Transcendental.Nuclear.FccContinuumPressureRadius

/-!
# `FccContinuumPressureRadius`, step 8 of 10: `radial_mode_pos`

Split from `QOU.Transcendental.Nuclear.FccContinuumPressureRadius` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 radial_mode_pos
-/

namespace QOU.Nuclear.FccContinuumPressureRadius

variable {R : Type*} [CommRing R]

/-- With `k = π/R_b` the mode is positive on `(0, R_b)`: it is nodeless. -/
theorem radial_mode_pos {Rb r : ℝ} (hr : 0 < r) (hrR : r < Rb) :
    0 < radialMode (Real.pi / Rb) r := by
  have hRb : 0 < Rb := hr.trans hrR
  have h1 : 0 < Real.pi / Rb * r := by positivity
  have h2 : Real.pi / Rb * r < Real.pi := by
    rw [div_mul_eq_mul_div, div_lt_iff₀ hRb]
    exact mul_lt_mul_of_pos_left hrR Real.pi_pos
  exact div_pos (Real.sin_pos_of_pos_of_lt_pi h1 h2) hr

end QOU.Nuclear.FccContinuumPressureRadius
