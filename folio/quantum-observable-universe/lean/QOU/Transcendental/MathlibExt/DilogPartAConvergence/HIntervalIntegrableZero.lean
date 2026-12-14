import QOU.Transcendental.MathlibExt.DilogPartAConvergence.HBoundsIoc

/-!
# `DilogPartAConvergence`, step 10 of 14: `h_intervalIntegrable_zero`

Split from `QOU.Transcendental.MathlibExt.DilogPartAConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartAConvergence.lean`.

Archimedean step: T3 h_intervalIntegrable_zero
-/

namespace DilogPartAConvergence
open _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory

/-- Tail integrability: `h` is interval-integrable on `[0,b]` for `0 < b ≤ 1`
    (continuous on `(0,b]`, bounded by `x/(1-x)`). -/
theorem h_intervalIntegrable_zero {x b : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (hb0 : 0 < b)
    (hb1 : b ≤ 1) :
    IntervalIntegrable (fun u => -Real.log (1 - x * u) / u) volume 0 b := by
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hb0.le]
  have hcontOn : ContinuousOn (fun u => -Real.log (1 - x * u) / u) (Set.Ioc 0 b) := by
    have hnum : ContinuousOn (fun u : ℝ => -Real.log (1 - x * u)) (Set.Ioc 0 b) := by
      refine ContinuousOn.neg (ContinuousOn.log
        ((by fun_prop : Continuous (fun u : ℝ => 1 - x * u)).continuousOn) (fun u hu => ?_))
      have : x * u < 1 := by nlinarith [mul_le_mul_of_nonneg_left (le_trans hu.2 hb1) hx0.le]
      exact ne_of_gt (by linarith)
    exact hnum.div continuousOn_id (fun u hu => ne_of_gt hu.1)
  have hmeas : AEStronglyMeasurable (fun u => -Real.log (1 - x * u) / u)
      (volume.restrict (Set.Ioc (0 : ℝ) b)) := hcontOn.aestronglyMeasurable measurableSet_Ioc
  haveI : IsFiniteMeasure (volume.restrict (Set.Ioc (0 : ℝ) b)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
  refine Integrable.mono' (g := fun _ => x / (1 - x)) (integrable_const _) hmeas ?_
  refine ae_restrict_of_forall_mem measurableSet_Ioc (fun u hu => ?_)
  obtain ⟨hb, hub⟩ := (h_bounds_Ioc hx0 hx1 hu.1 (le_trans hu.2 hb1))
  rw [Real.norm_eq_abs, abs_of_nonneg hb]; exact hub

end DilogPartAConvergence
