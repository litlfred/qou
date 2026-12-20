import QOU.Transcendental.Nuclear.FccContinuumPressureRadius.RadialModeEq
import QOU.Transcendental.Nuclear.FccContinuumPressureRadius

/-!
# `FccContinuumPressureRadius`, step 6 of 10: `radialMode_swave`

Split from `QOU.Transcendental.Nuclear.FccContinuumPressureRadius` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 radialMode_swave
-/

namespace QOU.Nuclear.FccContinuumPressureRadius

variable {R : Type*} [CommRing R]

/-- The two derivative statements and the s-wave equation together. -/
theorem radialMode_swave (k : ℝ) {r : ℝ} (hr : r ≠ 0) :
    HasDerivAt (radialMode k) (radialMode' k r) r ∧
      HasDerivAt (radialMode' k) (radialMode'' k r) r ∧
      radialMode'' k r + 2 / r * radialMode' k r = -k ^ 2 * radialMode k r :=
  ⟨hasDerivAt_radialMode k hr, hasDerivAt_radialMode' k hr, radial_mode_eq k hr⟩

end QOU.Nuclear.FccContinuumPressureRadius
