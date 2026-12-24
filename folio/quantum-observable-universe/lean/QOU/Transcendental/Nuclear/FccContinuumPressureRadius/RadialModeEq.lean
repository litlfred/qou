import QOU.Transcendental.Nuclear.FccContinuumPressureRadius.HasDerivAtRadialModeX
import QOU.Transcendental.Nuclear.FccContinuumPressureRadius

/-!
# `FccContinuumPressureRadius`, step 5 of 10: `radial_mode_eq`

Split from `QOU.Transcendental.Nuclear.FccContinuumPressureRadius` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 radial_mode_eq
-/

namespace QOU.Nuclear.FccContinuumPressureRadius

variable {R : Type*} [CommRing R]

/-- **The s-wave equation.** `u'' + (2/r) u' = −k² u` for `r ≠ 0`. -/
theorem radial_mode_eq (k : ℝ) {r : ℝ} (hr : r ≠ 0) :
    radialMode'' k r + 2 / r * radialMode' k r = -k ^ 2 * radialMode k r := by
  simp only [radialMode'', radialMode', radialMode]
  field_simp
  ring

end QOU.Nuclear.FccContinuumPressureRadius
