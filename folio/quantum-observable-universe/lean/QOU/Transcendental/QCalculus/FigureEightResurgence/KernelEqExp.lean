import QOU.Transcendental.QCalculus.FigureEightResurgence.ExpoBound
import QOU.Transcendental.QCalculus.PhiBFibreExtension.PhiBEqExtensionInv
import QOU.Transcendental.MathlibExt.AnalyticIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The integrand of the state integral for real `b`

One step of the chain in `FigureEightResurgence.lean`.

On the line `Re w = Q/2` this is the real integral for Faddeev's function (`phiB_eq_extension_inv`).
Both sides are holomorphic in the strip.

Archimedean step: T3 kernel_eq_exp
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The integrand of the state integral for real `b`**, as an exponential. -/
theorem kernel_eq_exp {b : ℝ} (hb : 0 < b) {w : ℂ} (h0 : 0 < w.re) (h1 : w.re < b + b⁻¹) :
    nrm b * Complex.Faddeev.stateKernel b 0 w =
      exp (-∫ s in Ioi (0 : ℝ), expo (b ^ 2) (2 * b * w - 1 - b ^ 2) s) := by
  have hb' : 0 < (b : ℂ).re := by simpa using hb
  have hbc : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have hτ : 0 < b ^ 2 := by positivity
  let S : Set ℂ := {w | 0 < w.re} ∩ {w | w.re < b + b⁻¹}
  have oS : IsOpen S := (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)
  have cS : IsPreconnected S := ((convex_halfSpace_re_gt 0).inter (convex_halfSpace_re_lt _)).isPreconnected
  let f : ℂ → ℂ := fun w => nrm b * Complex.Faddeev.stateKernel b 0 w
  let g : ℂ → ℂ := fun w => exp (-∫ s in Ioi (0 : ℝ), expo (b ^ 2) (2 * b * w - 1 - b ^ 2) s)
  have af : AnalyticOnNhd ℂ f S := fun w hw => by
    have h := Complex.Faddeev.stateKernel_analyticAt (b := b) (ζ := 0) (w := w) hb' fun m n h => by
      have h2 := congrArg re h
      rw [show w * (b : ℂ) = ((b : ℝ) : ℂ) * w by ring, re_ofReal_mul,
        show (-(m + n * ((b : ℂ) * b)) : ℂ) = ((-(m + n * (b * b)) : ℝ) : ℂ) by push_cast; ring, ofReal_re] at h2
      have h3 : 0 < b * w.re := mul_pos hb hw.1
      have h4 : (0 : ℝ) ≤ m + n * (b * b) := by positivity
      linarith
    have i : AnalyticAt ℂ (fun w : ℂ => ((0 : ℂ), (b : ℂ), w)) w :=
      analyticAt_const.prod (analyticAt_const.prod analyticAt_id)
    exact analyticAt_const.mul (AnalyticAt.fun_comp (f := fun w : ℂ => ((0 : ℂ), (b : ℂ), w)) (x := w) h i)
  have ag : AnalyticOnNhd ℂ g S := fun w hw => by
    obtain ⟨η, hη, hη1, hη2⟩ : ∃ η > 0, η < b * w.re ∧ η < b * (b + b⁻¹ - w.re) := by
      obtain ⟨η, h1, h2⟩ := exists_between (lt_min (mul_pos hb hw.1) (mul_pos hb (sub_pos.2 hw.2)))
      exact ⟨η, h1, h2.trans_le (min_le_left _ _), h2.trans_le (min_le_right _ _)⟩
    set θ : ℂ → ℂ := fun w => 2 * b * w - 1 - b ^ 2 with hθ
    have θre : ∀ w, (θ w).re = 2 * (b * w.re) - 1 - b ^ 2 := fun w => by
      simp only [hθ]
      rw [show (2 * b * w - 1 - b ^ 2 : ℂ) = ((2 * b : ℝ) : ℂ) * w - ((1 + b ^ 2 : ℝ) : ℂ) by push_cast; ring,
        sub_re, re_ofReal_mul, ofReal_re]; ring
    have cθ : Continuous θ := by simp only [hθ]; fun_prop
    obtain ⟨C, hC⟩ := expo_bound hτ (mul_pos two_pos hη) (R := ‖θ w‖ + 1) (by positivity)
    have bb : b * b⁻¹ = 1 := mul_inv_cancel₀ hb.ne'
    have near : ∀ᶠ p : ℂ × ℂ in 𝓝 (w, 0), ‖θ p.1‖ ≤ ‖θ w‖ + 1 ∧ |(θ p.1).re| ≤ 1 + b ^ 2 - 2 * η := by
      have c1 : ContinuousAt (fun p : ℂ × ℂ => ‖θ p.1‖) (w, 0) := (cθ.comp continuous_fst).norm.continuousAt
      have c2 : ContinuousAt (fun p : ℂ × ℂ => |(θ p.1).re|) (w, 0) :=
        (continuous_re.comp (cθ.comp continuous_fst)).abs.continuousAt
      have l : |(θ w).re| < 1 + b ^ 2 - 2 * η := by
        rw [θre, abs_lt]; constructor <;> nlinarith
      filter_upwards [c1.eventually (gt_mem_nhds (lt_add_one _)), c2.eventually (gt_mem_nhds l)] with p h1 h2
      exact ⟨h1.le, h2.le⟩
    have me : ∀ z : ℂ, Measurable (expo (b ^ 2) z) := fun z => by unfold expo; fun_prop
    have key := Complex.analyticAt_integral (μ := volume) (p₀ := (w, 0))
      (F := fun p s => (Ioi (0 : ℝ)).indicator (expo (b ^ 2) (θ p.1)) s)
      (g := fun s => C * (1 + s ^ 2)⁻¹)
      (Eventually.of_forall fun p => ((me _).indicator measurableSet_Ioi).aestronglyMeasurable)
      (Eventually.of_forall fun p s => by
        by_cases hs : s ∈ Ioi (0 : ℝ)
        · simp only [indicator_of_mem hs]
          have aθ : AnalyticAt ℂ (fun p : ℂ × ℂ => θ p.1) p :=
            ((analyticAt_const.mul analyticAt_fst).sub analyticAt_const).sub analyticAt_const
          have a1 : AnalyticAt ℂ (fun p : ℂ × ℂ => sinh (θ p.1 * s)) p :=
            AnalyticAt.fun_comp (g := sinh) (f := fun p : ℂ × ℂ => θ p.1 * s)
              (differentiable_sinh.analyticAt _) (aθ.mul analyticAt_const)
          simp only [expo, div_eq_mul_inv]
          exact (a1.mul analyticAt_const).sub (aθ.mul analyticAt_const)
        · simp only [indicator_of_notMem hs]; exact analyticAt_const)
      (by
        have c0 : 0 ≤ C := by
          have := (norm_nonneg _).trans (hC (θ w) (by linarith) (near.self_of_nhds).2 1 one_pos)
          exact nonneg_of_mul_nonneg_left this (by norm_num)
        filter_upwards [near] with p hp s
        by_cases hs : s ∈ Ioi (0 : ℝ)
        · rw [indicator_of_mem hs]; exact hC _ hp.1 hp.2 s hs
        · rw [indicator_of_notMem hs, norm_zero]; positivity)
      (integrable_inv_one_add_sq.const_mul C)
    simp only [integral_indicator measurableSet_Ioi] at key
    have i : AnalyticAt ℂ (fun w : ℂ => (w, (0 : ℂ))) w := analyticAt_id.prod analyticAt_const
    exact (AnalyticAt.fun_comp (f := fun w : ℂ => (w, (0 : ℂ))) (x := w) key i).neg.cexp
  -- the axis
  have ax : ∀ x : ℝ, f (Complex.Faddeev.axisPoint b x) = g (Complex.Faddeev.axisPoint b x) := by
    intro x
    have e1 : ((2 : ℂ) * b * Complex.Faddeev.axisPoint b x - 1 - b ^ 2) = ((-(2 * x * b) : ℝ) : ℂ) * I := by
      unfold Complex.Faddeev.axisPoint; push_cast; field_simp; ring
    have e2 : ∀ s ∈ Ioi (0 : ℝ), expo (b ^ 2) (((-(2 * x * b) : ℝ) : ℂ) * I) s =
        ((-(b * QOU.MathlibExt.FaddeevPhiBRealIntegral.kernel b x (b * s)) : ℝ) : ℂ) * I := by
      intro s hs
      have hs0 : (s : ℝ) ≠ 0 := (show (0 : ℝ) < s from hs).ne'
      unfold expo QOU.MathlibExt.FaddeevPhiBRealIntegral.kernel
      rw [show ((-(2 * x * b) : ℝ) : ℂ) * I * s = ((-(2 * x * (b * s)) : ℝ) : ℂ) * I by push_cast; ring,
        sinh_mul_I, ← ofReal_sin, Real.sin_neg, show b * (b * s) = b ^ 2 * s by ring,
        mul_div_cancel_left₀ s hb.ne']
      have hsc : (s : ℂ) ≠ 0 := by exact_mod_cast hs0
      have S := (Real.sinh_ne_zero.2 hs0)
      have T := (Real.sinh_ne_zero.2 (mul_ne_zero hτ.ne' hs0))
      have Sc : (Real.sinh s : ℂ) ≠ 0 := by exact_mod_cast S
      have Tc : (Real.sinh (b ^ 2 * s) : ℂ) ≠ 0 := by exact_mod_cast T
      push_cast at Sc Tc ⊢
      field_simp
      ring
    have e3 : ∫ s in Ioi (0 : ℝ), expo (b ^ 2) (((-(2 * x * b) : ℝ) : ℂ) * I) s =
        ((-(QOU.MathlibExt.FaddeevPhiBRealIntegral.J b x) : ℝ) : ℂ) * I := by
      rw [setIntegral_congr_fun measurableSet_Ioi e2, integral_mul_const, integral_complex_ofReal, integral_neg,
        integral_const_mul,
        integral_comp_mul_left_Ioi (fun t => QOU.MathlibExt.FaddeevPhiBRealIntegral.kernel b x t) 0 hb,
        mul_zero, smul_eq_mul, mul_inv_cancel_left₀ hb.ne']
      rfl
    have e4 : Complex.Faddeev.extension b (Complex.Faddeev.axisPoint b x) =
        exp (-(QOU.MathlibExt.FaddeevPhiBRealIntegral.phase b x * I)) := by
      have := Complex.Faddeev.phiB_eq_extension_inv hb x
      rw [← inv_inv (Complex.Faddeev.extension _ _), ← this, QOU.MathlibExt.FaddeevPhiBRealIntegral.phiB, exp_neg]
    simp only [f, g]
    rw [e1, e3, Complex.Faddeev.stateKernel, e4, nrm, ← exp_nat_mul, ← exp_add, ← exp_add, ← exp_add]
    congr 1
    unfold QOU.MathlibExt.FaddeevPhiBRealIntegral.phase Complex.Faddeev.axisPoint
    push_cast
    field_simp
    ring_nf
    simp only [I_sq]
    ring
  have axre : ∀ x : ℝ, (Complex.Faddeev.axisPoint b x).re = (b + b⁻¹) / 2 := fun x => by
    unfold Complex.Faddeev.axisPoint; rw [← ofReal_inv]; simp
  have hbi : 0 < b⁻¹ := inv_pos.2 hb
  have m0 : Complex.Faddeev.axisPoint b (0 : ℝ) ∈ S := by
    constructor
    · rw [mem_setOf_eq, axre]; positivity
    · rw [mem_setOf_eq, axre]; linarith
  have fr : ∃ᶠ z in 𝓝[≠] (Complex.Faddeev.axisPoint b (0 : ℝ)), f z = g z := by
    have t : Tendsto (fun x : ℝ => Complex.Faddeev.axisPoint b x) (𝓝[≠] 0) (𝓝[≠] (Complex.Faddeev.axisPoint b (0 : ℝ))) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have c : Continuous fun x : ℝ => Complex.Faddeev.axisPoint b x := by
          unfold Complex.Faddeev.axisPoint; fun_prop
        exact (c.tendsto 0).mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with x hx h
        apply hx
        have h2 : I * (x : ℂ) = I * ((0 : ℝ) : ℂ) := by
          have : Complex.Faddeev.axisPoint b x = Complex.Faddeev.axisPoint b (0 : ℝ) := h
          unfold Complex.Faddeev.axisPoint at this
          linear_combination -this
        exact_mod_cast mul_left_cancel₀ I_ne_zero h2
    exact t.frequently (Eventually.of_forall ax).frequently
  exact af.eqOn_of_preconnected_of_frequently_eq ag cS m0 fr ⟨h0, h1⟩

end QOU.QCalculus.FigureEightResurgence
