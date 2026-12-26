/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MassTheory.BlochRigidity.Reflection
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.ContinuousOnBlochD
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtZero
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.AnalyticOnNhdCLiTwoExt

/-!
# The Bloch–Wigner function is continuous on `ℂ`

Off `{0, 1}` it is differentiable (`hasFDerivAt_blochD`). At `0` the only term that could jump is
`log ‖z‖ · arg (1 - z)`, and it is at most `(3/2) ‖z‖ |log ‖z‖|`. The point `1` follows from
`D(1 - z) = -D(z)`. Used in `rem:hbar-square-cone-jackson`.

Archimedean step: T1 continuous_blochD
-/

open Complex Filter Topology QOU.MathlibExt

namespace QOU.Archimedean.FiveTermProof

/-- **The Bloch–Wigner function is continuous on all of `ℂ`.** -/
theorem continuous_blochD : Continuous blochD := by
  have h0 : ContinuousAt blochD 0 := by
    have hz : blochD 0 = 0 := by exact_mod_cast blochD_ofReal 0
    have hL : Tendsto (fun z : ℂ => (cLiTwoExt z).im) (𝓝 0) (𝓝 0) := by
      have h : ContinuousAt cLiTwoExt 0 :=
        (analyticOnNhd_cLiTwoExt 0 (by simp [notCut])).continuousAt
      have := (Complex.continuous_im.continuousAt (x := cLiTwoExt 0)).comp h
      simpa [ContinuousAt, Function.comp_def] using this
    have hG : Tendsto (fun z : ℂ => Real.log ‖z‖ * arg (1 - z)) (𝓝 0) (𝓝 0) := by
      have hb : Tendsto (fun z : ℂ => 3 / 2 * |‖z‖ * Real.log ‖z‖|) (𝓝 0) (𝓝 0) := by
        have h : Continuous (fun z : ℂ => 3 / 2 * |‖z‖ * Real.log ‖z‖|) :=
          continuous_const.mul (Real.continuous_mul_log.comp continuous_norm).abs
        simpa using h.tendsto 0
      refine squeeze_zero_norm' ?_ hb
      filter_upwards [Metric.ball_mem_nhds (0 : ℂ) (by norm_num : (0 : ℝ) < 1 / 2)] with z hzb
      have hz2 : ‖-z‖ ≤ 1 / 2 := by simpa using (mem_ball_zero_iff.1 hzb).le
      have h1 : |arg (1 - z)| ≤ 3 / 2 * ‖z‖ := by
        rw [← log_im, sub_eq_add_neg]
        exact (abs_im_le_norm _).trans (by simpa using norm_log_one_add_half_le_self hz2)
      rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_nonneg (norm_nonneg z)]
      nlinarith [mul_le_mul_of_nonneg_left h1 (abs_nonneg (Real.log ‖z‖))]
    rw [ContinuousAt, hz]
    refine Tendsto.congr' ?_ (by simpa using hL.add hG)
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) one_pos] with z hzb
    have hn : ‖z‖ < 1 := by simpa using hzb
    rw [blochD, if_neg (fun h => absurd ((h.2.trans_le (re_le_norm z)).trans hn) (lt_irrefl _)), DNZ]
  refine continuous_iff_continuousAt.2 fun z => ?_
  by_cases hz0 : z = 0
  · exact hz0 ▸ h0
  by_cases hz1 : z = 1
  · subst hz1
    have h : ContinuousAt (fun w : ℂ => -blochD (1 - w)) 1 := by
      refine (ContinuousAt.comp (f := fun w : ℂ => 1 - w) (g := blochD) ?_ (by fun_prop)).neg
      simpa using h0
    exact h.congr (Eventually.of_forall fun w => by simp only [blochD_one_sub, neg_neg])
  · exact (hasFDerivAt_blochD hz0 hz1).continuousAt

end QOU.Archimedean.FiveTermProof
