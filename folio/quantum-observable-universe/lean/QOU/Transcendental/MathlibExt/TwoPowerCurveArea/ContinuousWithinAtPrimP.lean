import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ContinuousOnLiTwo
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ExpnegMem

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `continuousWithinAt_primP`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem continuousWithinAt_primP : ContinuousWithinAt primP (Ici 0) 0 := by
  unfold primP
  have hL : ContinuousOn (fun a : ℝ => LiTwo (exp (-a))) (Ici 0) :=
    continuousOn_LiTwo.comp (by fun_prop) fun c hc => expneg_mem hc
  refine ContinuousWithinAt.sub ?_ (hL 0 (by simp))
  -- `a log (1 - e^{-a}) → 0`
  have hx : Tendsto (fun x : ℝ => Real.log x * x) (𝓝[>] 0) (𝓝 0) := by
    simpa using tendsto_log_mul_rpow_nhdsGT_zero (r := 1) one_pos
  have hg : Tendsto (fun a : ℝ => 1 - exp (-a)) (𝓝[>] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · have : Continuous fun a : ℝ => 1 - exp (-a) := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with a ha
      have : exp (-a) < 1 := by simpa using ha
      exact sub_pos.mpr this
  have h0 : Tendsto (fun a : ℝ => 2 * (Real.log (1 - exp (-a)) * (1 - exp (-a)))) (𝓝[>] 0) (𝓝 0) := by
    simpa using (hx.comp hg).const_mul 2
  have key : Tendsto (fun a : ℝ => a * Real.log (1 - exp (-a))) (𝓝[>] 0) (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' h0 tendsto_const_nhds ?_ ?_
    · filter_upwards [Ioo_mem_nhdsGT (show (0 : ℝ) < 1 by norm_num)] with a ha
      have hT : exp (-a) < 1 := by simpa using ha.1
      have hlog : Real.log (1 - exp (-a)) ≤ 0 :=
        Real.log_nonpos (by linarith) (by have := exp_pos (-a); linarith)
      -- `a ≤ 2 (1 - e^{-a})` for `0 < a < 1`
      have h1 : exp (-a) ≤ 1 - a / 2 := by
        have h2 := Real.add_one_le_exp a
        rw [exp_neg, inv_le_comm₀ (exp_pos _) (by linarith [ha.2])]
        refine le_trans ?_ h2
        rw [inv_le_iff_one_le_mul₀ (by linarith [ha.2])]
        nlinarith [ha.1, ha.2]
      nlinarith [ha.1]
    · filter_upwards [self_mem_nhdsWithin] with a ha
      have hT : exp (-a) < 1 := by simpa using ha
      exact mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha)
        (Real.log_nonpos (by linarith) (by have := exp_pos (-a); linarith))
  have : ContinuousWithinAt (fun a : ℝ => a * Real.log (1 - exp (-a))) (Ioi 0) 0 := by
    simpa [ContinuousWithinAt] using key
  exact continuousWithinAt_Ioi_iff_Ici.mp this

end TwoPowerCurve
