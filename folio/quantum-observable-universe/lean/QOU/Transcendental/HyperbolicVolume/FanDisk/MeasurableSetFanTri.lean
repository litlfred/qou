import QOU.Transcendental.HyperbolicVolume.FanDisk.LintegralRadial

set_option autoImplicit false

/-!
# Fans over a disk: `measurableSet_fanTri`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanDisk`.

Archimedean step: T3 `measurableSet_fanTri`
-/

open Real MeasureTheory Set

namespace QOU.HyperbolicVolume

/-- The isosceles triangle with apex `0` and base vertices `e^{±iθ}` on the unit circle. -/
def fanTri (θ : ℝ) : Set ℂ := {w | |w.im| ≤ w.re * Real.tan θ ∧ w.re ≤ Real.cos θ}

theorem measurableSet_fanTri (θ : ℝ) : MeasurableSet (fanTri θ) := by
  have h : IsClosed (fanTri θ) := by
    have e : fanTri θ = {w : ℂ | |w.im| ≤ w.re * Real.tan θ} ∩ {w | w.re ≤ Real.cos θ} := rfl
    rw [e]
    exact (isClosed_le Complex.continuous_im.abs (Complex.continuous_re.mul continuous_const)).inter
      (isClosed_le Complex.continuous_re continuous_const)
  exact h.measurableSet

end QOU.HyperbolicVolume
