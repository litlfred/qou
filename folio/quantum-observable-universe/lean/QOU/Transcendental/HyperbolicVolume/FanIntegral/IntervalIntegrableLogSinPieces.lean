import QOU.Transcendental.HyperbolicVolume.FanIntegral.LogOneSubCosSqDivAe

set_option autoImplicit false

/-!
# The fan integral: `intervalIntegrable_log_sin_pieces`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanIntegral`.

Archimedean step: T3 `intervalIntegrable_log_sin_pieces`
-/

open Real intervalIntegral MeasureTheory
open scoped Interval

namespace QOU.HyperbolicVolume
open QOU.Knot

theorem intervalIntegrable_log_sin_pieces (θ : ℝ) :
    IntervalIntegrable (fun φ => Real.log (2 * Real.sin (θ + φ))) volume (-θ) θ ∧
    IntervalIntegrable (fun φ => Real.log (2 * Real.sin (θ - φ))) volume (-θ) θ ∧
    IntervalIntegrable (fun φ => Real.log (2 * Real.sin (φ + π / 2))) volume (-θ) θ := by
  refine ⟨?_, ?_, ?_⟩
  · have h := (intervalIntegrable_log_two_sin 0 (2 * θ)).comp_add_left θ
    rwa [show (0:ℝ) - θ = -θ by ring, show 2 * θ - θ = θ by ring] at h
  · have h := (intervalIntegrable_log_two_sin 0 (2 * θ)).comp_sub_left θ
    rw [show θ - (0:ℝ) = θ by ring, show θ - 2 * θ = -θ by ring] at h
    exact h.symm
  · have h := (intervalIntegrable_log_two_sin (-θ + π / 2) (θ + π / 2)).comp_add_right (π / 2)
    rwa [show -θ + π / 2 - π / 2 = -θ by ring, show θ + π / 2 - π / 2 = θ by ring] at h

end QOU.HyperbolicVolume
