import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelBound
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAnalyticAt
import QOU.Transcendental.MathlibExt.PoleLineShift

/-!
# The line moved past the pole of order three

One step of `PowerStateIntegral.lean`.

The general statement on a vertical line and a pole, for the integrand of the state integral.

Archimedean step: T3 powLine_sub
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- **The line moved past the triple pole at `0`.** -/
theorem powLine_sub {A D : ℕ} (hAD : A + D = 3) {b ζ : ℂ} (hb : 0 < b.re) {h₀ h₁ : ℝ} (l0 : h₀ < 0) (l1 : 0 < h₁)
    (a1 : -b.re < h₀) (a2 : -b⁻¹.re < h₀) (b1 : h₁ < b.re) (b2 : h₁ < b⁻¹.re)
    (hζ : InStrip A D h₁ b ζ) :
    powLine A D h₁ b ζ - powLine A D h₀ b ζ = 2 * Real.pi * coef2 (powNumer A D b ζ) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  let U : Set ℂ := {w | -b.re < w.re} ∩ {w | |w.re| < b⁻¹.re}
  have hU : IsOpen U := (isOpen_lt continuous_const continuous_re).inter
    (isOpen_lt (continuous_abs.comp continuous_re) continuous_const)
  have hsub : ∀ s : ℂ, h₀ ≤ s.re → s.re ≤ h₁ → s ∈ U := fun s h1 h2 =>
    ⟨show -b.re < s.re by linarith, show |s.re| < b⁻¹.re from abs_lt.2 ⟨by linarith, by linarith⟩⟩
  have hN : DifferentiableOn ℂ (powNumer A D b ζ) U := by
    intro w hw
    have h1 : AnalyticAt ℂ (regExtension b) w :=
      AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => regExtension p.1 p.2) (f := fun w => (b, w))
        (regExtension_analyticAt hb hw.1 hw.2) (analyticAt_const.prod analyticAt_id)
    have h2 : Differentiable ℂ fun w : ℂ => exp (-(A * (Real.pi * I * (w ^ 2 - (b + b⁻¹) * w)))) := by
      fun_prop
    have h3 : Differentiable ℂ fun w : ℂ => exp (2 * Real.pi * I * ζ * w) := by fun_prop
    exact (((h1.differentiableAt.pow _).mul (h2 w)).mul (h3 w)).differentiableWithinAt
  have U0 : U ∈ 𝓝 (0 : ℂ) := hU.mem_nhds (hsub 0 (by simpa using l0.le) (by simpa using l1.le))
  obtain ⟨N, hNe⟩ : ∃ N, N = powNumer A D b ζ := ⟨_, rfl⟩
  rw [← hNe] at hN ⊢
  have d1 : DifferentiableOn ℂ (dslope N 0) U := (differentiableOn_dslope U0).2 hN
  have d2 : DifferentiableOn ℂ (dslope (dslope N 0) 0) U := (differentiableOn_dslope U0).2 d1
  have d3 : DifferentiableOn ℂ (dslope (dslope (dslope N 0) 0) 0) U := (differentiableOn_dslope U0).2 d2
  have st : ∀ (F : ℂ → ℂ) (s : ℂ), F s = F 0 + s * dslope F 0 s := fun F s => by
    have := sub_smul_dslope F 0 s
    rw [smul_eq_mul, sub_zero] at this
    rw [this]; ring
  -- the coefficient of `s²`
  have c2 : dslope (dslope N 0) 0 0 = coef2 N := by
    have a := (d1.analyticAt U0)
    have e1 : deriv N =ᶠ[𝓝 0] fun s => dslope N 0 s + s * deriv (dslope N 0) s := by
      filter_upwards [a.eventually_analyticAt] with s hs
      have := ((hasDerivAt_id s).fun_mul hs.differentiableAt.hasDerivAt).const_add (N 0)
      have e : N = fun s => N 0 + s * dslope N 0 s := funext (st N)
      conv_lhs => rw [e]
      exact this.deriv.trans (by simp)
    have e2 := (a.differentiableAt.hasDerivAt.fun_add
      ((hasDerivAt_id (0 : ℂ)).fun_mul a.deriv.differentiableAt.hasDerivAt)).deriv
    simp only [id] at e2
    rw [coef2, e1.deriv_eq, e2, dslope_same]; ring
  have hK : ∀ s ∈ U, s ≠ 0 → powKernel A D b ζ s =
      (∑ j ∈ Finset.range 2, (fun j => if j = 0 then N 0 else if j = 1 then dslope N 0 0 else coef2 N) j *
        (s ^ (2 - j + 1))⁻¹) + (fun j => if j = 0 then N 0 else if j = 1 then dslope N 0 0 else coef2 N) 2 / s +
        dslope (dslope (dslope N 0) 0) 0 s := by
    intro s hs h0
    have e : powKernel A D b ζ s = N s / s ^ 3 := by
      rw [hNe, powNumer, powKernel, regExtension_eq hb hs.2 h0, mul_pow, hAD]
      field_simp
    rw [e, st N s, st (dslope N 0) s, st (dslope (dslope N 0) 0) s, c2]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    norm_num
    field_simp
    ring
  have int : ∀ h : ℝ, h ≤ h₁ → GoodLine h b → Integrable fun y : ℝ => powKernel A D b ζ (h + y * I) := by
    intro h h2 hg
    have hζ' : InStrip A D h b ζ := by
      obtain ⟨u, v⟩ := hζ
      have mA : (A : ℝ) * ((b + b⁻¹).re / 2 - h₁) ≤ A * ((b + b⁻¹).re / 2 - h) := by gcongr
      have mD : (D : ℝ) * ((b + b⁻¹).re / 2 - h₁) ≤ D * ((b + b⁻¹).re / 2 - h) := by gcongr
      exact ⟨u.trans_le (by linarith), v.trans_le (by linarith)⟩
    obtain ⟨η, hη, C, hC⟩ := powKernel_bound hb0 hg hζ'
    refine ((RamanujanMaster.integrable_exp_neg_mul_abs hη).const_mul C).mono'
      (Continuous.aestronglyMeasurable (continuous_iff_continuousAt.2 fun y => ?_))
      (Eventually.of_forall hC.self_of_nhds)
    exact ContinuousAt.comp (g := fun q : ℂ × ℂ × ℂ => powKernel A D q.2.1 q.1 q.2.2)
      (f := fun y : ℝ => (ζ, b, (h + y * I : ℂ)))
      (powKernel_analyticAt hb (hg.2.self_of_nhds y)).continuousAt (by fun_prop)
  -- decay in the strip
  obtain ⟨C, hC, hE⟩ := extension_strip_bound hb (r := max (-h₀) h₁) (lt_max_of_lt_right l1)
    (max_lt (by linarith) b1) (max_lt (by linarith) b2)
  set d := stripGap A D h₁ b ζ
  have hd : 0 < d := lt_min hζ.1 hζ.2
  set K := powConst A D b ζ (max (-h₀) h₁)
  have hB : Tendsto (fun y : ℝ => C ^ (A + D) * K * Real.exp (-(2 * Real.pi * d * y))) atTop (𝓝 0) := by
    have h1 : Tendsto (fun y : ℝ => 2 * Real.pi * d * y) atTop atTop :=
      tendsto_id.const_mul_atTop (by have := Real.pi_pos; positivity)
    simpa using (Real.tendsto_exp_neg_atTop_nhds_zero.comp h1).const_mul (C ^ (A + D) * K)
  have key := integral_vertical_sub_eq_coeff l0 l1 hU hsub d3 hK hB
    (fun s h1 h2 h3 => by
      have hr : |s.re| ≤ max (-h₀) h₁ := abs_le.2
        ⟨by linarith [le_max_left (-h₀) h₁], h2.trans (le_max_right _ _)⟩
      obtain ⟨e1, e2⟩ := hE s hr h3
      have hs : ((s.re : ℂ) + s.im * I) = s := re_add_im s
      have mA : (A : ℝ) * ((b + b⁻¹).re / 2 - h₁) ≤ A * ((b + b⁻¹).re / 2 - s.re) := by gcongr
      have mD : (D : ℝ) * ((b + b⁻¹).re / 2 - h₁) ≤ D * ((b + b⁻¹).re / 2 - s.re) := by gcongr
      have := powKernel_le (A := A) (D := D) (b := b) (ζ := ζ) (C := C) (x := s.re) (y := s.im) (d := d)
        ((min_le_left _ _).trans (add_le_add_left mA _)) ((min_le_right _ _).trans (sub_le_sub_right mD _))
        (by rwa [hs]) (by rwa [hs])
      rw [hs] at this
      refine this.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left ?_ (pow_nonneg hC.le _))
        (Real.exp_pos _).le)
      have hm : |max (-h₀) h₁| = max (-h₀) h₁ := abs_of_pos (lt_max_of_lt_right l1)
      have := Real.pi_pos
      simp only [K, powConst, hm]
      gcongr)
    (int h₀ (by linarith) (goodLine_left hb l0 a1 a2)) (int h₁ le_rfl (goodLine_right hb l1))
  simpa using! key

end Complex.Faddeev
