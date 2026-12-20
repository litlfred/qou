import QOU.Transcendental.Nuclear.FccContinuumPressureRadius.HasDerivAtCosMul
import QOU.Transcendental.Nuclear.FccContinuumPressureRadius

/-!
# `FccContinuumPressureRadius`, step 3 of 10: `hasDerivAt_radialMode`

Split from `QOU.Transcendental.Nuclear.FccContinuumPressureRadius` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_radialMode
-/

namespace QOU.Nuclear.FccContinuumPressureRadius

variable {R : Type*} [CommRing R]

theorem hasDerivAt_radialMode (k : ℝ) {r : ℝ} (hr : r ≠ 0) :
    HasDerivAt (radialMode k) (radialMode' k r) r := by
  have h := (hasDerivAt_sin_mul k r).div (hasDerivAt_id r) hr
  have hf : radialMode k = (fun t => Real.sin (k * t)) / id := by
    funext t; simp [radialMode]
  rw [hf]
  convert h using 1
  simp only [radialMode', id]
  field_simp

end QOU.Nuclear.FccContinuumPressureRadius
