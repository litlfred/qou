import QOU.Transcendental.MathlibExt.HalfStripContour.IntegralLineEq
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAnalyticAt
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelLe
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound

/-!
# Lines to the right of the poles

One step towards the state integral with `φ_b^{A+D}` as an analytic function of `(ζ, b)`.

Archimedean step: T3 powLine_right
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- **The line of the state integral may be any line to the right of the poles** on which it converges. -/
theorem powLine_right {A D : ℕ} {b ζ : ℂ} (hb : 0 < b.re) {h₁ h : ℝ} (l1 : 0 < h₁) (l2 : h₁ ≤ h)
    (hζ : InStrip A D h b ζ) : MeasureTheory.Integrable (fun y : ℝ => powKernel A D b ζ (h + y * I)) ∧
      powLine A D h₁ b ζ = powLine A D h b ζ := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have pi := Real.pi_pos
  obtain ⟨C, hC, hE⟩ := extension_bound hb (x₀ := h₁) (x₁ := h) l1
  replace hE := hE.self_of_nhds
  obtain ⟨d, hd⟩ : ∃ d, d = min (A * ((b + b⁻¹).re / 2 - h) + ζ.re) (D * ((b + b⁻¹).re / 2 - h) - ζ.re) := ⟨_, rfl⟩
  have d0 : 0 < d := hd ▸ lt_min hζ.1 hζ.2
  refine Complex.HalfStrip.integral_line_eq (f := powKernel A D b ζ) (C := C ^ (A + D) * powConst A D b ζ h)
    (η := 2 * Real.pi * d) l2 (by positivity) (fun w w1 _ => ?_) fun x y x1 x2 => ?_
  · refine (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ × ℂ => powKernel A D p.2.1 p.1 p.2.2)
      (f := fun w : ℂ => (ζ, b, w)) (powKernel_analyticAt hb fun m n e => ?_)
      (analyticAt_const.prod (analyticAt_const.prod analyticAt_id))).differentiableAt
    have e2 : w = -(m * b⁻¹ + n * b) := by
      apply mul_right_cancel₀ hb0
      rw [e]; field_simp
    have := congrArg re e2
    simp at this
    have h3 : 0 ≤ (m : ℝ) * b⁻¹.re := by positivity
    have h4 : 0 ≤ (n : ℝ) * b.re := by positivity
    rw [inv_re] at h3
    linarith
  · obtain ⟨e1, e2⟩ := hE (x + y * I) (by simpa using x1) (by simpa using x2)
    have a1 : (A : ℝ) * ((b + b⁻¹).re / 2 - h) ≤ A * ((b + b⁻¹).re / 2 - x) := by gcongr
    have a2 : (D : ℝ) * ((b + b⁻¹).re / 2 - h) ≤ D * ((b + b⁻¹).re / 2 - x) := by gcongr
    refine (powKernel_le (d := d) ((hd ▸ min_le_left _ _).trans (by linarith)) ((hd ▸ min_le_right _ _).trans (by linarith))
      (by simpa using e1) (by simpa using e2)).trans ?_
    rw [powConst, powConst, abs_of_pos (by linarith : 0 < x), abs_of_pos (by linarith : 0 < h)]
    gcongr

end Complex.Faddeev
