import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum.HMonotoneOnIoc

/-!
# `DilogPartBBranchPointSum`, step 5 of 13: `h_continuousOn_Icc`

Split from `QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointSum.lean`.

Archimedean step: T3 h_continuousOn_Icc
-/

namespace DilogPartBBranchPointSum
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory Filter Topology

/-! ### V3 brick 3b — going-up per-cell integral bounds

The going-up generalisations of Part A's `h_continuousOn` / `h_intervalIntegrable`
/ `h_integral_le_right` / `h_integral_ge_left`, on cells `[a,b] ⊆ (0, 1/x)`
(hypothesis `x·b < 1` in place of `b ≤ 1`).  With `h` monotone increasing
(`h_monotoneOn_Ioc`), the per-cell integral is squeezed between the left/right
endpoint values. -/

/-- Continuity of `h(u) = −log(1 − x u)/u` on `[a,b] ⊆ (0, 1/x)` (`x·b < 1`). -/
theorem h_continuousOn_Icc {x a b : ℝ} (hx0 : 0 < x) (ha : 0 < a) (hb : x * b < 1) :
    ContinuousOn (fun u => -Real.log (1 - x * u) / u) (Set.Icc a b) := by
  have hnum : ContinuousOn (fun u : ℝ => -Real.log (1 - x * u)) (Set.Icc a b) := by
    refine ContinuousOn.neg (ContinuousOn.log
      ((by fun_prop : Continuous (fun u : ℝ => 1 - x * u)).continuousOn) (fun u hu => ?_))
    have hxu : x * u ≤ x * b := mul_le_mul_of_nonneg_left hu.2 hx0.le
    exact ne_of_gt (by linarith)
  exact hnum.div continuousOn_id (fun u hu => ne_of_gt (lt_of_lt_of_le ha hu.1))

end DilogPartBBranchPointSum
