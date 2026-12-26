import QOU.Transcendental.HyperbolicVolume.FanIntegral.ClausenZeroPrime

set_option autoImplicit false

/-!
# The fan integral: `log_one_sub_cos_sq_div`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanIntegral`.

Archimedean step: T3 `log_one_sub_cos_sq_div`
-/

open Real intervalIntegral MeasureTheory
open scoped Interval

namespace QOU.HyperbolicVolume
open QOU.Knot

/-- On `(-θ, θ)`, `1 − cos²θ / cos²φ` factors as `(2 sin(θ+φ))(2 sin(θ−φ)) / (2 sin(φ+π/2))²`. -/
theorem log_one_sub_cos_sq_div {θ φ : ℝ} (hθ : θ < π / 2) (h1 : -θ < φ) (h2 : φ < θ) :
    Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)
      = Real.log (2 * Real.sin (θ + φ)) + Real.log (2 * Real.sin (θ - φ))
        - 2 * Real.log (2 * Real.sin (φ + π / 2)) := by
  have hθ0 : 0 < θ := by linarith
  have hpi := Real.pi_pos
  have hs1 : 0 < Real.sin (θ + φ) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs2 : 0 < Real.sin (θ - φ) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hc : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hsc : Real.sin (φ + π / 2) = Real.cos φ := Real.sin_add_pi_div_two φ
  rw [hsc]
  have key : 1 - Real.cos θ ^ 2 / Real.cos φ ^ 2
      = (2 * Real.sin (θ + φ)) * (2 * Real.sin (θ - φ)) / (2 * Real.cos φ) ^ 2 := by
    rw [Real.sin_add, Real.sin_sub]
    field_simp
    have := Real.sin_sq_add_cos_sq θ
    have := Real.sin_sq_add_cos_sq φ
    nlinarith [this]
  rw [key, Real.log_div (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_pow]
  push_cast; ring

end QOU.HyperbolicVolume
