import QOU.Transcendental.HyperbolicVolume.FanIntegral.IntervalIntegrableLogSinPieces

set_option autoImplicit false

/-!
# The fan integral: `intervalIntegrable_log_one_sub_cos_sq_div`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanIntegral`.

Archimedean step: T3 `intervalIntegrable_log_one_sub_cos_sq_div`
-/

open Real intervalIntegral MeasureTheory
open scoped Interval

namespace QOU.HyperbolicVolume
open QOU.Knot

theorem intervalIntegrable_log_one_sub_cos_sq_div {θ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) :
    IntervalIntegrable (fun φ => Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)) volume (-θ) θ := by
  obtain ⟨iA, iB, iC⟩ := intervalIntegrable_log_sin_pieces θ
  exact ((iA.add iB).sub (iC.const_mul 2)).congr_ae (log_one_sub_cos_sq_div_ae h0 hθ).symm

end QOU.HyperbolicVolume
