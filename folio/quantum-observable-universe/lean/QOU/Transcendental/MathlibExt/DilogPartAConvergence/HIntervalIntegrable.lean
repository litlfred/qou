import QOU.Transcendental.MathlibExt.DilogPartAConvergence.HContinuousOn

/-!
# `DilogPartAConvergence`, step 5 of 14: `h_intervalIntegrable`

Split from `QOU.Transcendental.MathlibExt.DilogPartAConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartAConvergence.lean`.

Archimedean step: T3 h_intervalIntegrable
-/

namespace DilogPartAConvergence
open _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory

/-- `h` is interval-integrable on any `[a,b] ⊆ (0,1]`. -/
theorem h_intervalIntegrable {x a b : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (hb1 : b ≤ 1) (ha : 0 < a)
    (hab : a ≤ b) :
    IntervalIntegrable (fun u => -Real.log (1 - x * u) / u) volume a b := by
  apply ContinuousOn.intervalIntegrable
  rw [Set.uIcc_of_le hab]
  exact h_continuousOn hx0 hx1 hb1 ha

end DilogPartAConvergence
