import QOU.Transcendental.MathlibExt.FaddeevStateShift.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateShift.RegExtensionEq
import QOU.Transcendental.MathlibExt.FaddeevStateShift.RegExtensionAnalyticAt
import QOU.Transcendental.MathlibExt.FaddeevStateShift.ExtensionStripBound

/-!
# The state integral across its double pole at `0`

-- Ref: [garoufalidis-wheeler-modular] §5.5.

Moving the line from `Re w = h₁ > 0` to `Re w = h₀ < 0`, short of the next poles, changes the state
integral by `2π N'(0)`, where `N(w) = w² · stateKernel b ζ w` is holomorphic at `0`.

*Why.* The shift equation writes `w · extension b w` as `extension b (w + b)` over
`(1 − e^{2πi b w})/w`, which has no zero in the strip. So the kernel has a double pole at `0` and no
other pole there, and it decays exponentially at both ends of the strip.

Archimedean step: T3 lineState_sub
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- **The line moved past the double pole at `0`.** -/
theorem lineState_sub {b ζ : ℂ} (hb : 0 < b.re) {h₀ h₁ : ℝ} (l0 : h₀ < 0) (l1 : 0 < h₁)
    (a1 : -b.re < h₀) (a2 : -b⁻¹.re < h₀) (b1 : h₁ < b.re) (b2 : h₁ < b⁻¹.re)
    (hζ : |ζ.re| < (b + b⁻¹).re / 2 - h₁) :
    lineState h₁ b ζ - lineState h₀ b ζ = 2 * Real.pi * deriv (stateNumer b ζ) 0 := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  let U : Set ℂ := {w | -b.re < w.re} ∩ {w | |w.re| < b⁻¹.re}
  have hU : IsOpen U := (isOpen_lt continuous_const continuous_re).inter
    (isOpen_lt (continuous_abs.comp continuous_re) continuous_const)
  have hsub : ∀ s : ℂ, h₀ ≤ s.re → s.re ≤ h₁ → s ∈ U := fun s h1 h2 =>
    ⟨show -b.re < s.re by linarith, show |s.re| < b⁻¹.re from abs_lt.2 ⟨by linarith, by linarith⟩⟩
  have hN : DifferentiableOn ℂ (stateNumer b ζ) U := by
    intro w hw
    have h1 : AnalyticAt ℂ (regExtension b) w :=
      AnalyticAt.comp' (g := fun p : ℂ × ℂ => regExtension p.1 p.2) (f := fun w => (b, w))
        (regExtension_analyticAt hb hw.1 hw.2) (analyticAt_const.prod analyticAt_id)
    have h2 : Differentiable ℂ fun w : ℂ => exp (-(Real.pi * I * (w ^ 2 - (b + b⁻¹) * w))) := by
      fun_prop
    have h3 : Differentiable ℂ fun w : ℂ => exp (2 * Real.pi * I * ζ * w) := by fun_prop
    exact (((h1.differentiableAt.pow 2).mul (h2 w)).mul (h3 w)).differentiableWithinAt
  have hK : ∀ s ∈ U, s ≠ 0 → stateNumer b ζ s / s ^ 2 = stateKernel b ζ s := by
    intro s hs h0
    rw [stateNumer, stateKernel, regExtension_eq hb hs.2 h0]
    field_simp
  have line : ∀ h : ℝ, h ≠ 0 → h₀ ≤ h → h ≤ h₁ → ∀ y : ℝ,
      stateNumer b ζ (h + y * I) / (h + y * I : ℂ) ^ 2 = stateKernel b ζ (h + y * I) := by
    intro h hh h1 h2 y
    refine hK _ (hsub _ (by simpa using h1) (by simpa using h2)) fun h0 => hh ?_
    have := congrArg re h0; simpa using this
  have int : ∀ h : ℝ, h ≤ h₁ → GoodLine h b → Integrable fun y : ℝ => stateKernel b ζ (h + y * I) := by
    intro h h2 hg
    obtain ⟨η, hη, C, hC⟩ := stateKernel_bound hb0 hg (ζ₀ := ζ) (by linarith)
    refine ((RamanujanMaster.integrable_exp_neg_mul_abs hη).const_mul C).mono'
      (Continuous.aestronglyMeasurable (continuous_iff_continuousAt.2 fun y => ?_))
      (Eventually.of_forall hC.self_of_nhds)
    exact ContinuousAt.comp (g := fun q : ℂ × ℂ × ℂ => stateKernel q.2.1 q.1 q.2.2)
      (f := fun y : ℝ => (ζ, b, (h + y * I : ℂ)))
      (stateKernel_analyticAt hb (hg.2.self_of_nhds y)).continuousAt (by fun_prop)
  have g0 := goodLine_left hb l0 a1 a2
  have g1 := goodLine_right hb l1
  -- decay in the strip
  obtain ⟨C, hC, hE⟩ := extension_strip_bound hb (r := max (-h₀) h₁) (lt_max_of_lt_right l1)
    (max_lt (by linarith) b1) (max_lt (by linarith) b2)
  set d := (b + b⁻¹).re / 2 - h₁ - |ζ.re|
  have hd : 0 < d := by simp only [d]; linarith
  set K := kernelConst b ζ (max (-h₀) h₁)
  have hB : Tendsto (fun y : ℝ => C ^ 2 * K * Real.exp (-(2 * Real.pi * d * y))) atTop (𝓝 0) := by
    have h1 : Tendsto (fun y : ℝ => 2 * Real.pi * d * y) atTop atTop :=
      tendsto_id.const_mul_atTop (by have := Real.pi_pos; positivity)
    simpa using (Real.tendsto_exp_neg_atTop_nhds_zero.comp h1).const_mul (C ^ 2 * K)
  have key := integral_vertical_sub_eq_deriv l0 l1 hU hsub hN hB
    (fun s h1 h2 h3 => by
      have hs0 : s ≠ 0 := by rintro rfl; simp at h3; linarith
      have hr : |s.re| ≤ max (-h₀) h₁ := abs_le.2
        ⟨by linarith [le_max_left (-h₀) h₁], h2.trans (le_max_right _ _)⟩
      obtain ⟨e1, e2⟩ := hE s hr h3
      rw [hK s (hsub s h1 h2) hs0]
      have hs : ((s.re : ℂ) + s.im * I) = s := re_add_im s
      have := stateKernel_le (b := b) (ζ := ζ) (C := C) (x := s.re) (y := s.im) (d := d)
        (by simp only [d]; linarith) (by rwa [hs]) (by rwa [hs])
      rw [hs] at this
      refine this.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left ?_ (sq_nonneg _))
        (Real.exp_pos _).le)
      have hm : |max (-h₀) h₁| = max (-h₀) h₁ := abs_of_pos (lt_max_of_lt_right l1)
      have := Real.pi_pos
      simp only [K, kernelConst, hm]
      gcongr)
    ((int h₀ (by linarith) g0).congr (Eventually.of_forall fun y =>
      (line h₀ l0.ne le_rfl (by linarith) y).symm))
    ((int h₁ le_rfl g1).congr (Eventually.of_forall fun y =>
      (line h₁ l1.ne' (by linarith) le_rfl y).symm))
  simp only [line h₀ l0.ne le_rfl (by linarith), line h₁ l1.ne' (by linarith) le_rfl] at key
  exact key

end Complex.Faddeev
