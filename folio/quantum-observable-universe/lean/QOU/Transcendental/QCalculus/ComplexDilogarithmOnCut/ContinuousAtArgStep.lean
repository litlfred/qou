import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.IntervalIntegrableClogOneSubDivOfReal

/-!
# `ComplexDilogarithmOnCut`, step 11 of 26: `continuousAt_arg_step`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 continuousAt_arg_step
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- The `arg` step is **locally constant** away from the sign change. -/
theorem continuousAt_arg_step {x u : ℝ} (hxu : 1 - x * u ≠ 0) :
    ContinuousAt (fun v : ℝ => if 1 - x * v < 0 then Real.pi else 0) u := by
  have hc : ContinuousAt (fun v : ℝ => 1 - x * v) u := by fun_prop
  rcases lt_or_gt_of_ne hxu with h | h
  · have hev : (fun v : ℝ => if 1 - x * v < 0 then Real.pi else 0)
        =ᶠ[nhds u] (fun _ : ℝ => Real.pi) := by
      filter_upwards [hc.eventually (eventually_lt_nhds h)] with v hv
      rw [if_pos hv]
    exact continuousAt_const.congr hev.symm
  · have hev : (fun v : ℝ => if 1 - x * v < 0 then Real.pi else 0)
        =ᶠ[nhds u] (fun _ : ℝ => (0 : ℝ)) := by
      filter_upwards [hc.eventually (eventually_gt_nhds h)] with v hv
      rw [if_neg (not_lt.mpr hv.le)]
    exact continuousAt_const.congr hev.symm

end QOU.MathlibExt
