import QOU.Transcendental.Nuclear.FccContinuumPressureRadius.RadialModeSwave
import QOU.Transcendental.Nuclear.FccContinuumPressureRadius

/-!
# `FccContinuumPressureRadius`, step 7 of 10: `radial_mode_node`

Split from `QOU.Transcendental.Nuclear.FccContinuumPressureRadius` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 radial_mode_node
-/

namespace QOU.Nuclear.FccContinuumPressureRadius

variable {R : Type*} [CommRing R]

/-- With `k = π/R_b` the mode vanishes at the ball radius. -/
theorem radial_mode_node {Rb : ℝ} (hRb : Rb ≠ 0) : radialMode (Real.pi / Rb) Rb = 0 := by
  simp [radialMode, div_mul_cancel₀ Real.pi hRb]

end QOU.Nuclear.FccContinuumPressureRadius
