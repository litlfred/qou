import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ContinuousOnPrimE
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.TendstoMulExpneg
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.TendstoPrimEAtTop
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.TendstoPrimPAtTop
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.IsPowerCurveBoundAtTop

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `IsPowerCurve.tendsto_pot_atTop`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem IsPowerCurve.tendsto_pot_atTop {n : ℝ} (hn : 1 < n) {b : ℝ → ℝ} (h : IsPowerCurve n b) {m : ℝ}
    (hm : 0 < m) :
    Tendsto (fun a => pot (m * a) (m * b a)) atTop (𝓝 (-primE 0)) := by
  have hma : Tendsto (fun a : ℝ => m * a) atTop atTop := tendsto_id.const_mul_atTop hm
  have hb : Tendsto b atTop (𝓝 0) := by
    have hz : Tendsto (fun a : ℝ => 4 / (n - 1) * exp (-a)) atTop (𝓝 0) := by
      simpa using tendsto_exp_neg_atTop_nhds_zero.const_mul (4 / (n - 1))
    refine squeeze_zero' ?_ ?_ hz
    · filter_upwards [eventually_ge_atTop 1] with a ha using (h a (by linarith)).1.le
    · filter_upwards [eventually_ge_atTop 1] with a ha using h.bound_atTop hn ha
  have hab : Tendsto (fun a => m * a * (m * b a)) atTop (𝓝 0) := by
    have hz : Tendsto (fun a : ℝ => m ^ 2 * (4 / (n - 1)) * (a * exp (-a))) atTop (𝓝 0) := by
      simpa using tendsto_mul_expneg.const_mul (m ^ 2 * (4 / (n - 1)))
    refine squeeze_zero' ?_ ?_ hz
    · filter_upwards [eventually_ge_atTop 1] with a ha
      have := (h a (by linarith)).1
      have : 0 < a := by linarith
      positivity
    · filter_upwards [eventually_ge_atTop 1] with a ha
      have h1 := h.bound_atTop hn ha
      have h2 : 0 ≤ m ^ 2 * a := by positivity
      calc m * a * (m * b a) = m ^ 2 * a * b a := by ring
        _ ≤ m ^ 2 * a * (4 / (n - 1) * exp (-a)) := mul_le_mul_of_nonneg_left h1 h2
        _ = _ := by ring
  have hmb : Tendsto (fun a => m * b a) atTop (𝓝[≥] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨by simpa using hb.const_mul m, ?_⟩
    filter_upwards [eventually_ge_atTop 1] with a ha
    exact (mul_pos hm (h a (by linarith)).1).le
  have hE := (continuousOn_primE 0 (by simp)).tendsto.comp hmb
  have hS : Tendsto (fun a => m * a + m * b a) atTop atTop :=
    tendsto_atTop_mono' _ (by
      filter_upwards [eventually_ge_atTop 1] with a ha
      have := mul_pos hm (h a (by linarith)).1
      linarith) hma
  have := (((tendsto_primP_atTop.comp hma).sub hE).add (tendsto_primE_atTop.comp hS)).sub hab
  simpa [pot, Function.comp_def] using this

end TwoPowerCurve
