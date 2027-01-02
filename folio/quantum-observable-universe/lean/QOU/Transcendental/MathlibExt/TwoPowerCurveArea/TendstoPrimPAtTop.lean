import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ContinuousOnLiTwo
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.LiTwoZeroPrime
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ExpnegMem
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.TendstoExpneg
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.TendstoMulExpneg

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `tendsto_primP_atTop`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem tendsto_primP_atTop : Tendsto primP atTop (𝓝 0) := by
  have h1 : Tendsto (fun a : ℝ => a * Real.log (1 - exp (-a))) atTop (𝓝 0) := by
    have hb : Tendsto (fun a : ℝ => -(2 * (a * exp (-a)))) atTop (𝓝 0) := by
      simpa using (tendsto_mul_expneg.const_mul 2).neg
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hb tendsto_const_nhds ?_ ?_
    · have h2 : ∀ᶠ a : ℝ in atTop, exp (-a) < 1 / 2 :=
        tendsto_exp_neg_atTop_nhds_zero.eventually_lt_const (by norm_num)
      filter_upwards [eventually_ge_atTop 0, h2] with a ha hT
      have hT0 := exp_pos (-a)
      have h := Real.one_sub_inv_le_log_of_pos (show 0 < 1 - exp (-a) by linarith)
      have h3 : -(2 * exp (-a)) ≤ 1 - (1 - exp (-a))⁻¹ := by
        rw [show 1 - (1 - exp (-a))⁻¹ = -(exp (-a) / (1 - exp (-a))) by
          field_simp [show 1 - exp (-a) ≠ 0 by linarith]; ring]
        refine neg_le_neg ?_
        rw [div_le_iff₀ (by linarith)]; nlinarith
      calc -(2 * (a * exp (-a))) = a * -(2 * exp (-a)) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left (h3.trans h) ha
    · filter_upwards [eventually_ge_atTop 0] with a ha
      refine mul_nonpos_of_nonneg_of_nonpos ha (Real.log_nonpos ?_ ?_)
      · have := (expneg_mem ha).2; linarith
      · have := exp_pos (-a); linarith
  have h2 : Tendsto (fun c : ℝ => LiTwo (exp (-c))) atTop (𝓝 0) := by
    have := (continuousOn_LiTwo 0 ⟨le_rfl, zero_le_one⟩).tendsto.comp tendsto_expneg
    simpa [LiTwo_zero', Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using this
  (have hsf := h1.sub h2; simp [primP] at hsf ⊢; exact hsf)

end TwoPowerCurve
