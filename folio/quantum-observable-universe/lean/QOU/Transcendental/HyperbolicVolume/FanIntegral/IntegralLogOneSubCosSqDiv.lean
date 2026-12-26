import QOU.Transcendental.HyperbolicVolume.FanIntegral.IntervalIntegrableLogOneSubCosSqDiv

set_option autoImplicit false

/-!
# The fan integral: `integral_log_one_sub_cos_sq_div`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanIntegral`.

Archimedean step: T3 `integral_log_one_sub_cos_sq_div`
-/

open Real intervalIntegral MeasureTheory
open scoped Interval

namespace QOU.HyperbolicVolume
open QOU.Knot

set_option maxHeartbeats 1000000 in
/-- **The angular integral.** For `0 < θ < π/2`,
`∫_{-θ}^{θ} log(1 − cos²θ / cos²φ) dφ = −2 Cl₂(2θ)`. -/
theorem integral_log_one_sub_cos_sq_div {θ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) :
    ∫ φ in (-θ)..θ, Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)
      = -2 * ClausenFunctionMathlibFiller.Cl_2 (2 * θ) := by
  have hpi := Real.pi_pos
  have hae : ∫ φ in (-θ)..θ, Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)
      = ∫ φ in (-θ)..θ, (Real.log (2 * Real.sin (θ + φ)) + Real.log (2 * Real.sin (θ - φ))
        - 2 * Real.log (2 * Real.sin (φ + π / 2))) := by
    refine intervalIntegral.integral_congr_ae ?_
    have hne : ∀ᵐ x ∂(volume : Measure ℝ), x ≠ θ := by
      simp [ae_iff, measure_singleton]
    filter_upwards [hne] with x hx hmem
    rw [Set.uIoc_of_le (by linarith)] at hmem
    exact log_one_sub_cos_sq_div hθ hmem.1 (lt_of_le_of_ne hmem.2 hx)
  have iA : IntervalIntegrable (fun φ => Real.log (2 * Real.sin (θ + φ))) volume (-θ) θ := by
    have h := (intervalIntegrable_log_two_sin 0 (2 * θ)).comp_add_left θ
    rwa [show (0:ℝ) - θ = -θ by ring, show 2 * θ - θ = θ by ring] at h
  have iB : IntervalIntegrable (fun φ => Real.log (2 * Real.sin (θ - φ))) volume (-θ) θ := by
    have h := (intervalIntegrable_log_two_sin 0 (2 * θ)).comp_sub_left θ
    rw [show θ - (0:ℝ) = θ by ring, show θ - 2 * θ = -θ by ring] at h
    exact h.symm
  have iC : IntervalIntegrable (fun φ => Real.log (2 * Real.sin (φ + π / 2))) volume (-θ) θ := by
    have h := (intervalIntegrable_log_two_sin (-θ + π / 2) (θ + π / 2)).comp_add_right (π / 2)
    rwa [show -θ + π / 2 - π / 2 = -θ by ring, show θ + π / 2 - π / 2 = θ by ring] at h
  rw [hae, intervalIntegral.integral_sub (iA.add iB) (iC.const_mul 2),
    intervalIntegral.integral_add iA iB, intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_comp_add_left (fun u => Real.log (2 * Real.sin u)),
    intervalIntegral.integral_comp_sub_left (fun u => Real.log (2 * Real.sin u)),
    intervalIntegral.integral_comp_add_right (fun u => Real.log (2 * Real.sin u)),
    integral_log_two_sin, integral_log_two_sin, integral_log_two_sin]
  have e1 : θ + -θ = 0 := by ring
  have e2 : θ - θ = 0 := by ring
  have e3 : θ - -θ = 2 * θ := by ring
  rw [e1, e2, e3, show θ + θ = 2 * θ by ring]
  simp only [mul_zero, clausen_zero']
  rw [show 2 * (2 * θ) = 4 * θ by ring, show 2 * (-θ + π / 2) = π - 2 * θ by ring,
    show 2 * (θ + π / 2) = π + 2 * θ by ring]
  rw [clausen_eq_series ⟨by linarith, by linarith⟩, clausen_eq_series ⟨by linarith, by linarith⟩,
    clausen_eq_series ⟨by linarith, by linarith⟩]
  have hdup := Cl_2_duplication (θ := 2 * θ) (by linarith) (by linarith)
  have hrefl := Cl_2_two_pi_sub (π - 2 * θ)
  rw [show 2 * π - (π - 2 * θ) = π + 2 * θ by ring] at hrefl
  rw [show 4 * θ = 2 * (2 * θ) by ring, hdup, hrefl]
  ring

end QOU.HyperbolicVolume
