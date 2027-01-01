import QOU.Transcendental.MathlibExt.PowerStateExtension.IsPowerSeries
import QOU.Transcendental.QCalculus.FigureEightResurgence.ExtensionInv

/-!
# The extension in the lower quadrant

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 lower_series
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev

/-- **The extension is the sum of the residues for `1/b`** if `Re b > 0`, `Im b < 0`, `|b| < 1`. -/
theorem lower_series {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {G : ℂ → ℂ → ℂ} (hG : IsPower A D G) {b : ℂ}
    (hr : 0 < b.re) (hi : b.im < 0) (hb : ‖b‖ < 1) (ζ : ℂ) : G ζ b = 2 * Real.pi * coef2 (resFun A D b⁻¹ ζ) := by
  have A1 : (0 : ℝ) < A := by exact_mod_cast Nat.pos_of_ne_zero hA
  have D1 : (0 : ℝ) < D := by exact_mod_cast Nat.pos_of_ne_zero hD
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 b0; positivity
  have hii : 0 < b⁻¹.im := by rw [inv_im]; have := normSq_pos.2 b0; have := neg_pos.2 hi; positivity
  obtain ⟨h, h0, h1, h2⟩ : ∃ h : ℝ, 0 < h ∧ h < b.re ∧ h < b⁻¹.re :=
    ⟨min b.re b⁻¹.re / 2, by positivity, by have := min_le_left b.re b⁻¹.re; linarith,
      by have := min_le_right b.re b⁻¹.re; linarith⟩
  have aG : ∀ z, AnalyticAt ℂ (fun z => G z b) z := fun z =>
    AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun z : ℂ => (z, b)) (hG.ana _ _ hr hb)
      (analyticAt_id.prod analyticAt_const)
  have aS : ∀ z, AnalyticAt ℂ (fun z => 2 * Real.pi * coef2 (resFun A D b⁻¹ z)) z := fun z =>
    analyticAt_const.mul (coef2_resFun_analyticAt (b := fun _ => b⁻¹) (ζ := fun z => z) hA hD analyticAt_const
      analyticAt_id hbi hii)
  have near : (fun z => G z b) =ᶠ[𝓝 0] fun z => 2 * Real.pi * coef2 (resFun A D b⁻¹ z) := by
    have g : 0 < (b + b⁻¹).re / 2 - h := by rw [add_re]; linarith
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) (lt_min (mul_pos A1 g) (mul_pos D1 g))] with z hz
    rw [mem_ball_zero_iff, lt_min_iff] at hz
    have a := abs_le.1 (abs_re_le_norm z)
    have s : InStrip A D h b z := ⟨by linarith [hz.1], by linarith [hz.2]⟩
    have s' : InStrip A D h b⁻¹ z := by unfold InStrip; rw [inv_inv, add_comm b⁻¹ b]; exact s
    rw [isPower_eq hG hr hb h0 s, ← powLine_eq hAD hA hD hbi hii h0 h2 (by rwa [inv_inv]) s', powLine, powLine]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    have e := FigureEightResurgence.extension_inv hr (w := h + y * I) (by simpa using h0) (by simp only [add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]; linarith)
    simp only [powKernel, inv_inv, e, add_comm b⁻¹ b]
  exact congrFun (AnalyticOnNhd.eq_of_eventuallyEq (fun z _ => aG z) (fun z _ => aS z) near) ζ

end QOU.QCalculus.FiveTwoResurgence
