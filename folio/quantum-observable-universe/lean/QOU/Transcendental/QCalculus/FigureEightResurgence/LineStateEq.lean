import QOU.Transcendental.MathlibExt.HalfStripContour.IntegralHalfStrip
import QOU.Transcendental.MathlibExt.FaddeevStateKernel
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound
import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# Moving the line to the right of the poles

One step of the chain in `FigureEightResurgence.lean`.

Cauchy's theorem in the upper and in the lower half strip. The two horizontal edges at height `0` cancel.

Archimedean step: T3 lineState_eq
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The line of the state integral may be any line to the right of the poles** on which it converges. -/
theorem lineState_eq {b ζ : ℂ} (hb : 0 < b.re) {h₁ h : ℝ} (l1 : 0 < h₁) (l2 : h₁ ≤ h)
    (hζ : |ζ.re| < (b + b⁻¹).re / 2 - h) :
    Integrable (fun y : ℝ => Complex.Faddeev.stateKernel b ζ (h + y * I)) ∧
      Complex.Faddeev.lineState h₁ b ζ = Complex.Faddeev.lineState h b ζ := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  obtain ⟨C, hC, hE⟩ := Complex.Faddeev.extension_bound hb (x₀ := h₁) (x₁ := h) l1
  replace hE := hE.self_of_nhds
  obtain ⟨d, hd⟩ : ∃ d, d = (b + b⁻¹).re / 2 - h - |ζ.re| := ⟨_, rfl⟩
  have d0 : 0 < 2 * Real.pi * d := by have := Real.pi_pos; have : 0 < d := by linarith
                                      positivity
  obtain ⟨K, hK⟩ : ∃ K, K = C ^ 2 * Complex.Faddeev.kernelConst b ζ h := ⟨_, rfl⟩
  have bd : ∀ x y : ℝ, h₁ ≤ x → x ≤ h → ‖Complex.Faddeev.stateKernel b ζ (x + y * I)‖ ≤
      K * Real.exp (-(2 * Real.pi * d * |y|)) := by
    intro x y x1 x2
    obtain ⟨e1, e2⟩ := hE (x + y * I) (by simpa using x1) (by simpa using x2)
    refine (Complex.Faddeev.stateKernel_le (d := d) (by linarith) (by simpa using e1) (by simpa using e2)).trans ?_
    rw [hK, Complex.Faddeev.kernelConst, Complex.Faddeev.kernelConst, abs_of_pos (by linarith : 0 < x),
      abs_of_pos (by linarith : 0 < h)]
    have := Real.pi_pos
    gcongr
  have np : ∀ w : ℂ, 0 < w.re → ∀ m n : ℕ, w * b ≠ -(m + n * (b * b)) := by
    intro w hw m n e
    have e2 : w = -(m * b⁻¹ + n * b) := by
      apply mul_right_cancel₀ hb0
      rw [e]; field_simp
    have := congrArg re e2
    simp at this
    have h3 : 0 ≤ (m : ℝ) * b⁻¹.re := by positivity
    have h4 : 0 ≤ (n : ℝ) * b.re := by positivity
    rw [inv_re] at h3
    linarith
  have dK : ∀ w : ℂ, 0 < w.re → DifferentiableAt ℂ (Complex.Faddeev.stateKernel b ζ) w := fun w hw =>
    (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ × ℂ => Complex.Faddeev.stateKernel p.2.1 p.1 p.2.2)
      (f := fun w : ℂ => (ζ, b, w)) (Complex.Faddeev.stateKernel_analyticAt hb (np w hw))
      (analyticAt_const.prod (analyticAt_const.prod analyticAt_id))).differentiableAt
  obtain ⟨u1, u2, u3⟩ := Complex.HalfStrip.integral_halfStrip (f := Complex.Faddeev.stateKernel b ζ) (v := 0)
    (C := K) l2 d0 (fun s s1 _ _ => dK s (by linarith)) (fun s s1 s2 s3 => by
      have := bd s.re s.im s1 s2; rwa [re_add_im, abs_of_nonneg s3] at this)
  obtain ⟨w1, w2, w3⟩ := Complex.HalfStrip.integral_halfStrip (f := fun s => Complex.Faddeev.stateKernel b ζ (-s))
    (a := -h) (b := -h₁) (v := 0) (C := K) (by linarith) d0
    (fun s _ s2 _ => (dK (-s) (by simp; linarith)).comp s (f := fun s : ℂ => -s) (by fun_prop))
    (fun s s1 s2 s3 => by
      have := bd (-s).re (-s).im (by simp; linarith) (by simp; linarith)
      rwa [re_add_im, neg_im, abs_neg, abs_of_nonneg s3] at this)
  have neg_line : ∀ c y : ℝ, -(((-c : ℝ) : ℂ) + y * I) = c + ((-y : ℝ) : ℂ) * I := fun c y => by push_cast; ring
  simp only [neg_line] at w1 w2 w3
  have lo : ∀ c : ℝ, IntegrableOn (fun y : ℝ => Complex.Faddeev.stateKernel b ζ (c + ((-y : ℝ) : ℂ) * I)) (Ioi 0) →
      IntegrableOn (fun y : ℝ => Complex.Faddeev.stateKernel b ζ (c + y * I)) (Iic 0) := by
    intro c hc
    have := (integrableOn_Ici_iff_integrableOn_Ioi).2 hc
    simpa using (integrableOn_Iic_iff_integrableOn_Iio (b := (0 : ℝ))).2
      ((integrable_indicator_iff measurableSet_Iio).1 (by
        have h2 := ((integrable_indicator_iff measurableSet_Ioi).2 hc).comp_neg
        refine h2.congr (Eventually.of_forall fun y => ?_)
        by_cases hy : y < 0 <;> simp [indicator, hy]))
  have sp : ∀ c : ℝ, IntegrableOn (fun y : ℝ => Complex.Faddeev.stateKernel b ζ (c + ((-y : ℝ) : ℂ) * I)) (Ioi 0) →
      IntegrableOn (fun y : ℝ => Complex.Faddeev.stateKernel b ζ (c + y * I)) (Ioi 0) →
      Complex.Faddeev.lineState c b ζ = (∫ y in Ioi (0 : ℝ), Complex.Faddeev.stateKernel b ζ (c + ((-y : ℝ) : ℂ) * I)) +
        ∫ y in Ioi (0 : ℝ), Complex.Faddeev.stateKernel b ζ (c + y * I) := by
    intro c h1 h2
    rw [Complex.Faddeev.lineState, ← intervalIntegral.integral_Iic_add_Ioi (lo c h1) h2,
      integral_comp_neg_Ioi (0 : ℝ) fun y : ℝ => Complex.Faddeev.stateKernel b ζ (c + y * I), neg_zero]
  refine ⟨?_, ?_⟩
  · rw [← integrableOn_univ, ← Iic_union_Ioi (a := (0 : ℝ))]; exact (lo h w1).union u2
  · rw [sp h₁ w2 u1, sp h w1 u2, u3, w3]
    have : ∫ x in (-h)..(-h₁), Complex.Faddeev.stateKernel b ζ (-(x + ((0 : ℝ) : ℂ) * I)) =
        ∫ x in h₁..h, Complex.Faddeev.stateKernel b ζ (x + ((0 : ℝ) : ℂ) * I) := by
      have e := intervalIntegral.integral_comp_neg (a := -h) (b := -h₁)
        fun x : ℝ => Complex.Faddeev.stateKernel b ζ (x + ((0 : ℝ) : ℂ) * I)
      rw [neg_neg, neg_neg] at e
      rw [← e]
      refine intervalIntegral.integral_congr fun x _ => ?_
      simp
    rw [this]; ring

end QOU.QCalculus.FigureEightResurgence
