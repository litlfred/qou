import QOU.Transcendental.HyperbolicVolume.Height.LintegralImageAffine

set_option autoImplicit false

/-!
# The height integral over a fan: `normSq_mul_heightDensity`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Height`.

Archimedean step: T3 `normSq_mul_heightDensity`
-/

open MeasureTheory Set
open scoped Real

namespace QOU.HyperbolicVolume
open QOU.FluidDynamics

/-- The height density is carried to `1/(2(1 − |u|²))` by `u ↦ o + c u`, with its Jacobian. -/
theorem normSq_mul_heightDensity (o c u : ℂ) (hc : c ≠ 0) :
    ENNReal.ofReal (Complex.normSq c) * heightDensity o ‖c‖ (o + c * u) = shadowDensity u := by
  rw [heightDensity, shadowDensity, ← ENNReal.ofReal_mul (Complex.normSq_nonneg c)]
  congr 1
  have hn : ‖o + c * u - o‖ = ‖c‖ * ‖u‖ := by rw [add_sub_cancel_left, norm_mul]
  rw [hn, Complex.normSq_eq_norm_sq]
  have hc' : 0 < ‖c‖ := norm_pos_iff.mpr hc
  by_cases h : 1 - ‖u‖ ^ 2 = 0
  · have : ‖c‖ ^ 2 - (‖c‖ * ‖u‖) ^ 2 = 0 := by rw [mul_pow]; nlinarith
    rw [h, this]; simp
  · have : ‖c‖ ^ 2 - (‖c‖ * ‖u‖) ^ 2 = ‖c‖ ^ 2 * (1 - ‖u‖ ^ 2) := by ring
    rw [this]; field_simp

end QOU.HyperbolicVolume
