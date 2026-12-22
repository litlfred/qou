import QOU.Transcendental.Nuclear.FccContinuumPressureRadius.HasDerivAtRadialMode
import QOU.Transcendental.Nuclear.FccContinuumPressureRadius

/-!
# `FccContinuumPressureRadius`, step 4 of 10: `hasDerivAt_radialMode'`

Split from `QOU.Transcendental.Nuclear.FccContinuumPressureRadius` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_radialMode'
-/

namespace QOU.Nuclear.FccContinuumPressureRadius

variable {R : Type*} [CommRing R]

theorem hasDerivAt_radialMode' (k : ℝ) {r : ℝ} (hr : r ≠ 0) :
    HasDerivAt (radialMode' k) (radialMode'' k r) r := by
  have h1 := ((hasDerivAt_cos_mul k r).const_mul k).div (hasDerivAt_id r) hr
  have h2 := (hasDerivAt_sin_mul k r).div ((hasDerivAt_id r).pow 2) (pow_ne_zero 2 hr)
  have h := h1.sub h2
  have hf : radialMode' k =
      (fun y => k * Real.cos (k * y)) / id - (fun t => Real.sin (k * t)) / id ^ 2 := by
    funext t; simp [radialMode', mul_div_assoc]
  rw [hf]
  convert h using 1
  simp only [radialMode'', id, Pi.pow_apply]
  field_simp
  ring

end QOU.Nuclear.FccContinuumPressureRadius
