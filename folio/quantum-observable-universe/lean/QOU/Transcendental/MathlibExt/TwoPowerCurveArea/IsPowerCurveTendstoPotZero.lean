import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ContinuousWithinAtPrimP
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.IsPowerCurveBoundZero
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.PrimESubLe

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `IsPowerCurve.tendsto_pot_zero`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem IsPowerCurve.tendsto_pot_zero {n : ℝ} (hn : 1 < n) {b : ℝ → ℝ} (h : IsPowerCurve n b) {m : ℝ}
    (hm : 0 < m) :
    Tendsto (fun a => pot (m * a) (m * b a)) (𝓝[>] 0) (𝓝 (primP 0)) := by
  have hma : Tendsto (fun a : ℝ => m * a) (𝓝[>] 0) (𝓝 0) := by
    have : Continuous fun a : ℝ => m * a := by fun_prop
    simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
  have hP : Tendsto (fun a => primP (m * a)) (𝓝[>] 0) (𝓝 (primP 0)) := by
    refine continuousWithinAt_primP.tendsto.comp (tendsto_nhdsWithin_iff.mpr ⟨hma, ?_⟩)
    filter_upwards [self_mem_nhdsWithin] with a ha using (mul_pos hm ha).le
  have hE : Tendsto (fun a => primE (m * a + m * b a) - primE (m * b a)) (𝓝[>] 0) (𝓝 0) := by
    refine squeeze_zero_norm' ?_ hma
    filter_upwards [self_mem_nhdsWithin] with a ha
    exact primE_sub_le (mul_pos hm (h a ha).1) (mul_pos hm ha)
  have hab : Tendsto (fun a => m * a * (m * b a)) (𝓝[>] 0) (𝓝 0) := by
    have hz : Tendsto (fun a : ℝ => m * a * (m * (Real.log (2 * n) / (n - 1)))) (𝓝[>] 0) (𝓝 0) := by
      simpa using hma.mul_const (m * (Real.log (2 * n) / (n - 1)))
    refine squeeze_zero' ?_ ?_ hz
    · filter_upwards [self_mem_nhdsWithin] with a ha
      exact mul_nonneg (mul_pos hm ha).le (mul_pos hm (h a ha).1).le
    · filter_upwards [self_mem_nhdsWithin] with a ha
      exact mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left (h.bound_zero hn ha) hm.le) (mul_pos hm ha).le
  have := (hP.add hE).sub hab
  simp only [add_zero, sub_zero] at this
  refine this.congr fun a => ?_
  unfold pot; ring

end TwoPowerCurve
