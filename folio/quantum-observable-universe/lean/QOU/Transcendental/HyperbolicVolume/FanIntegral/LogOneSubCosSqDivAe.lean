import QOU.Transcendental.HyperbolicVolume.FanIntegral.LogOneSubCosSqDiv

set_option autoImplicit false

/-!
# The fan integral: `log_one_sub_cos_sq_div_ae`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanIntegral`.

Archimedean step: T3 `log_one_sub_cos_sq_div_ae`
-/

open Real intervalIntegral MeasureTheory
open scoped Interval

namespace QOU.HyperbolicVolume
open QOU.Knot

theorem log_one_sub_cos_sq_div_ae {θ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) :
    (fun φ => Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)) =ᵐ[volume.restrict (Ι (-θ) θ)]
      fun φ => Real.log (2 * Real.sin (θ + φ)) + Real.log (2 * Real.sin (θ - φ))
        - 2 * Real.log (2 * Real.sin (φ + π / 2)) := by
  have hne : ∀ᵐ x ∂(volume : Measure ℝ), x ≠ θ := by
    simp [ae_iff, measure_singleton]
  rw [Filter.EventuallyEq, ae_restrict_iff' measurableSet_uIoc]
  filter_upwards [hne] with x hx hmem
  rw [Set.uIoc_of_le (by linarith)] at hmem
  exact log_one_sub_cos_sq_div hθ hmem.1 (lt_of_le_of_ne hmem.2 hx)

end QOU.HyperbolicVolume
