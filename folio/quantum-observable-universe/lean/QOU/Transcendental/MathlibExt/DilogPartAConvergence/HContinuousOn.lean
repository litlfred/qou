import QOU.Transcendental.MathlibExt.DilogPartAConvergence.HMonotoneOn

/-!
# `DilogPartAConvergence`, step 4 of 14: `h_continuousOn`

Split from `QOU.Transcendental.MathlibExt.DilogPartAConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartAConvergence.lean`.

Archimedean step: T3 h_continuousOn
-/

namespace DilogPartAConvergence
open _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory

/-! ### B3.3 — per-cell monotone integral bounds -/

/-- `h(u) = −log(1 - x u)/u` is continuous on any `[a,b] ⊆ (0,1]`. -/
theorem h_continuousOn {x a b : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (hb1 : b ≤ 1) (ha : 0 < a) :
    ContinuousOn (fun u => -Real.log (1 - x * u) / u) (Set.Icc a b) := by
  have hnum : ContinuousOn (fun u : ℝ => -Real.log (1 - x * u)) (Set.Icc a b) := by
    refine ContinuousOn.neg (ContinuousOn.log
      ((by fun_prop : Continuous (fun u : ℝ => 1 - x * u)).continuousOn) (fun u hu => ?_))
    have hxu : x * u ≤ x := by
      calc x * u ≤ x * b := mul_le_mul_of_nonneg_left hu.2 hx0.le
        _ ≤ x * 1 := mul_le_mul_of_nonneg_left hb1 hx0.le
        _ = x := mul_one x
    exact ne_of_gt (by linarith)
  exact hnum.div continuousOn_id (fun u hu => ne_of_gt (lt_of_lt_of_le ha hu.1))

end DilogPartAConvergence
