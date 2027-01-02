import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.LiTwoZeroPrime
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ContinuousOnEta
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.TendstoExpneg
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.TendstoMulExpneg

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `tendsto_primE_atTop`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem tendsto_primE_atTop : Tendsto primE atTop (𝓝 0) := by
  have h1 : Tendsto (fun c : ℝ => c * Real.log (1 + exp (-c))) atTop (𝓝 0) := by
    refine squeeze_zero' ?_ ?_ tendsto_mul_expneg
    · filter_upwards [eventually_ge_atTop 0] with c hc
      exact mul_nonneg hc (Real.log_nonneg (by have := exp_pos (-c); linarith))
    · filter_upwards [eventually_ge_atTop 0] with c hc
      refine mul_le_mul_of_nonneg_left ?_ hc
      have := Real.log_le_sub_one_of_pos (show 0 < 1 + exp (-c) by have := exp_pos (-c); linarith)
      linarith
  have h2 : Tendsto (fun c : ℝ => eta (exp (-c))) atTop (𝓝 0) := by
    have := (continuousOn_eta 0 ⟨le_rfl, zero_le_one⟩).tendsto.comp tendsto_expneg
    simpa [eta, LiTwo_zero', Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using this
  (have hsf := h1.neg.sub h2; simp [primE] at hsf ⊢; exact hsf)

end TwoPowerCurve
