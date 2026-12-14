import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum.HContinuousOnIcc

/-!
# `DilogPartBBranchPointSum`, step 6 of 13: `h_intervalIntegrable_Icc`

Split from `QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointSum.lean`.

Archimedean step: T3 h_intervalIntegrable_Icc
-/

namespace DilogPartBBranchPointSum
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory Filter Topology

/-- `h` is interval-integrable on any `[a,b] ⊆ (0, 1/x)` (`x·b < 1`). -/
theorem h_intervalIntegrable_Icc {x a b : ℝ} (hx0 : 0 < x) (ha : 0 < a) (hb : x * b < 1)
    (hab : a ≤ b) :
    IntervalIntegrable (fun u => -Real.log (1 - x * u) / u) volume a b := by
  apply ContinuousOn.intervalIntegrable
  rw [Set.uIcc_of_le hab]
  exact h_continuousOn_Icc hx0 ha hb

end DilogPartBBranchPointSum
