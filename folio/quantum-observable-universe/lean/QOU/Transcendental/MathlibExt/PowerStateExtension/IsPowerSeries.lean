import QOU.Transcendental.MathlibExt.PowerStateExtension.IsPowerEq
import QOU.Transcendental.MathlibExt.PowerStateIntegral
import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResFunParam
import Mathlib.Analysis.Analytic.Uniqueness

/-!
# The extension is the sum of the residues

One step towards the state integral with `φ_b^{A+D}` as an analytic function of `(ζ, b)`.

Archimedean step: T3 isPower_series
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- **The extension is the sum of the residues** for all `ζ` and all `b` with `Re b, Im b > 0`, `|b| < 1`. -/
theorem isPower_series {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {G : ℂ → ℂ → ℂ} (hG : IsPower A D G) {b : ℂ}
    (hr : 0 < b.re) (hi : 0 < b.im) (hb : ‖b‖ < 1) (ζ : ℂ) : G ζ b = 2 * Real.pi * coef2 (resFun A D b ζ) := by
  have A1 : (0 : ℝ) < A := by exact_mod_cast Nat.pos_of_ne_zero hA
  have D1 : (0 : ℝ) < D := by exact_mod_cast Nat.pos_of_ne_zero hD
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 b0; positivity
  obtain ⟨h, h0, h1, h2⟩ : ∃ h : ℝ, 0 < h ∧ h < b.re ∧ h < b⁻¹.re :=
    ⟨min b.re b⁻¹.re / 2, by positivity, by have := min_le_left b.re b⁻¹.re; linarith,
      by have := min_le_right b.re b⁻¹.re; linarith⟩
  have aG : ∀ z, AnalyticAt ℂ (fun z => G z b) z := fun z =>
    AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun z : ℂ => (z, b)) (hG.ana _ _ hr hb)
      (analyticAt_id.prod analyticAt_const)
  have aS : ∀ z, AnalyticAt ℂ (fun z => 2 * Real.pi * coef2 (resFun A D b z)) z := fun z =>
    analyticAt_const.mul (coef2_resFun_analyticAt (b := fun _ => b) (ζ := fun z => z) hA hD analyticAt_const analyticAt_id hr hi)
  have near : (fun z => G z b) =ᶠ[𝓝 0] fun z => 2 * Real.pi * coef2 (resFun A D b z) := by
    have g : 0 < (b + b⁻¹).re / 2 - h := by rw [add_re]; linarith
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) (lt_min (mul_pos A1 g) (mul_pos D1 g))] with z hz
    rw [mem_ball_zero_iff, lt_min_iff] at hz
    have a := abs_le.1 (abs_re_le_norm z)
    have s : InStrip A D h b z := ⟨by linarith [hz.1], by linarith [hz.2]⟩
    rw [isPower_eq hG hr hb h0 s, powLine_eq hAD hA hD hr hi h0 h1 h2 s]
  exact congrFun (AnalyticOnNhd.eq_of_eventuallyEq (fun z _ => aG z) (fun z _ => aS z) near) ζ

end Complex.Faddeev
