import QOU.Transcendental.MathlibExt.PowerStateExtension.Defs
import QOU.Transcendental.MathlibExt.PowerStateExtension.IsPowerEq
import QOU.Transcendental.MathlibExt.PowerStateExtension.PowStripBound
import QOU.Transcendental.MathlibExt.PowerStateExtension.PowKernelShiftLe
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAnalyticAt
import QOU.Transcendental.MathlibExt.HalfStripContour

/-!
# The state integral at zeta = -1/b

One step towards the state integral with `φ_b^{A+D}` as an analytic function of `(ζ, b)`.

Archimedean step: T3 pow_state_neg_eq
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open MeasureTheory Set Filter Topology in
/-- **The state integral at `ζ = −1/b` as an integral over a broken line**, for real `0 < b < 1`: the part of the line
`Re w = h` above height `v` is moved left by `1/b`. The line lies to the left of `Q/2`. -/
theorem pow_state_neg_eq {A D : ℕ} (hAD : A + D = 3) (hA : 1 ≤ A) (hD : 1 ≤ D) {G : ℂ → ℂ → ℂ} (hG : IsPower A D G)
    {b h v : ℝ} (hb : 0 < b) (hb1 : b < 1) (h0 : 0 < h) (hbh : h < (b + b⁻¹) / 2) (hv : b / 2 ≤ v) :
    G (-(b : ℂ)⁻¹) b = Complex.HalfStrip.broken (powKernel A D b 0) (h - b⁻¹) h v (-(2 * Real.pi * I * (b : ℂ)⁻¹)) := by
  have hbc : 0 < (b : ℂ).re := by simpa using hb
  have hbn : ‖(b : ℂ)‖ < 1 := by rwa [norm_real, Real.norm_of_nonneg hb.le]
  have pi := Real.pi_pos
  have hbi : 0 < b⁻¹ := inv_pos.2 hb
  have v0 : 0 < v := by linarith
  have A1 : (1 : ℝ) ≤ A := by exact_mod_cast hA
  have D1 : (1 : ℝ) ≤ D := by exact_mod_cast hD
  have Q : ((b : ℂ) + (b : ℂ)⁻¹).re = b + b⁻¹ := by rw [← ofReal_inv, add_re, ofReal_re, ofReal_re]
  have bi1 : 1 < b⁻¹ := (one_lt_inv₀ hb).2 hb1
  obtain ⟨g, hg⟩ : ∃ g, g = (b + b⁻¹) / 2 - h := ⟨_, rfl⟩
  have g0 : 0 < g := by rw [hg]; linarith
  obtain ⟨K, K0, hK⟩ := pow_strip_bound A D hb (x₀ := h) (x₁ := h + b⁻¹) h0
  -- the bound in the half strip
  have up : ∀ s : ℂ, h - b⁻¹ ≤ s.re → s.re ≤ h → b / 2 ≤ s.im → ‖powKernel A D b 0 s‖ ≤
      8 * K * Real.exp (-(2 * Real.pi * (A * ((b + b⁻¹) / 2 - s.re)) * s.im)) := by
    intro s s1 s2 s3
    have a := powKernel_shift_le hAD hb s3
    have k := (hK (s.re + b⁻¹) s.im (by linarith) (by linarith)).1 (by linarith)
    rw [show (((s.re + b⁻¹ : ℝ) : ℂ) + s.im * I) = s + (b : ℂ)⁻¹ by
      conv_rhs => rw [← re_add_im s]
      push_cast; ring] at k
    rw [← Real.exp_nat_mul] at a
    have t := a.trans (mul_le_mul_of_nonneg_left k (by norm_num : (0 : ℝ) ≤ 8))
    rw [← le_div_iff₀ (Real.exp_pos _)] at t
    refine t.trans (le_of_eq ?_)
    rw [div_eq_mul_inv, ← Real.exp_neg, ← mul_assoc, mul_assoc (8 * K), ← Real.exp_add]
    ring_nf
  have dK : ∀ w : ℂ, 0 < w.re ∨ 0 < w.im → DifferentiableAt ℂ (powKernel A D b 0) w := by
    intro w hw
    refine (AnalyticAt.comp' (g := fun p : ℂ × ℂ × ℂ => powKernel A D p.2.1 p.1 p.2.2)
      (f := fun w : ℂ => (0, (b : ℂ), w)) (powKernel_analyticAt hbc fun m n e => ?_)
      (analyticAt_const.prod (analyticAt_const.prod analyticAt_id))).differentiableAt
    have e2 : w * (b : ℂ) = ((-(m + n * (b * b)) : ℝ) : ℂ) := by rw [e]; push_cast; ring
    have r := congrArg re e2
    have i := congrArg im e2
    rw [re_mul_ofReal, ofReal_re] at r
    rw [im_mul_ofReal, ofReal_im] at i
    rcases hw with hw | hw
    · have := mul_pos hw hb
      have : 0 ≤ (m : ℝ) + n * (b * b) := by positivity
      linarith
    · have := mul_pos hw hb
      linarith
  have c2 : (2 * Real.pi * I : ℂ) ≠ 0 := two_pi_I_ne_zero
  have mu : ∀ E : ℝ, 1 ≤ E → g ≤ E * g := fun E hE => by nlinarith
  have key := Complex.HalfStrip.eq_broken (E := powKernel A D b 0)
    (G := fun z => G (z / (2 * Real.pi * I)) b) (a := h - b⁻¹) (b := h) (v := v)
    (C := 8 * K * Real.exp (4 * Real.pi * ((A + D) * g) * v))
    (A := 2 * Real.pi * (D * g)) (B := 2 * Real.pi * (A * (g + b⁻¹))) (B' := 2 * Real.pi * (A * g))
    (δ := 2 * Real.pi * g) (by linarith) (by positivity) (by positivity) (by positivity) (by positivity)
    (fun z => AnalyticAt.comp' (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun z : ℂ => (z / (2 * Real.pi * I), (b : ℂ)))
      (hG.ana _ _ hbc hbn) ((analyticAt_id.div analyticAt_const c2).prod analyticAt_const))
    (fun z hz => ?_) ?_ (fun s s1 s2 s3 => (dK s (Or.inr (by linarith))))
    (fun s s1 s2 s3 => (up s s1 s2 (hv.trans s3)).trans ?_)
    (fun y hy => ?_)
    (fun y hy => ?_) (ζ := -(2 * Real.pi * I * (b : ℂ)⁻¹)) ?_ ?_
  · rw [← key]; congr 1; field_simp
  · have z1 : |(z / (2 * Real.pi * I)).re| < g := by
      refine (abs_re_le_norm _).trans_lt ?_
      rw [norm_div, norm_mul, norm_mul, norm_I, mul_one, Complex.norm_ofNat, norm_real, Real.norm_of_nonneg pi.le,
        div_lt_iff₀ (by positivity)]
      linarith
    have z2 := abs_lt.1 z1
    simp only
    rw [isPower_eq hG hbc hbn h0 (by
      rw [InStrip, Q, ← hg]; exact ⟨by linarith [mu A A1], by linarith [mu D D1]⟩), powLine]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    simp only [powKernel, mul_zero, zero_mul, exp_zero, mul_one]
    congr 2
    field_simp
  · refine continuous_iff_continuousAt.2 fun y => ?_
    exact (dK (h + y * I) (Or.inl (by simpa using h0))).continuousAt.comp (f := fun y : ℝ => (h + y * I : ℂ)) (by fun_prop)
  · have o : 1 ≤ Real.exp (4 * Real.pi * ((A + D) * g) * v) := Real.one_le_exp (by positivity)
    have s0 : 0 < s.im := by linarith
    calc _ ≤ 8 * K * Real.exp (-(2 * Real.pi * (A * g) * s.im)) := by rw [hg]; gcongr
      _ ≤ _ := by exact mul_le_mul_of_nonneg_right (le_mul_of_one_le_right (by positivity) o) (Real.exp_pos _).le
  · rcases le_total y 0 with y0 | y0
    · refine ((hK h y le_rfl (by linarith)).2 y0).trans ?_
      rw [← hg]
      have o : 1 ≤ Real.exp (4 * Real.pi * ((A + D) * g) * v) := Real.one_le_exp (by positivity)
      gcongr
      nlinarith
    · refine ((hK h y le_rfl (by linarith)).1 y0).trans ?_
      have o : 1 ≤ Real.exp (4 * Real.pi * ((A + D) * g) * v) := Real.one_le_exp (by positivity)
      have p : -(2 * Real.pi * (A * ((b + b⁻¹) / 2 - h)) * y) ≤ 0 := by rw [← hg, neg_nonpos]; positivity
      have q : 0 ≤ 2 * Real.pi * (D * g) * y := by positivity
      calc _ ≤ K * 1 := by gcongr; exact Real.exp_le_one_iff.2 p
        _ ≤ 8 * K * Real.exp (4 * Real.pi * ((A + D) * g) * v) * 1 := by nlinarith
        _ ≤ _ := by gcongr; exact Real.one_le_exp q
  · have := up (((h - b⁻¹ : ℝ) : ℂ) + y * I) (by simp) (by simpa using hbi.le) (by simpa using (hv.trans hy.le))
    refine this.trans ?_
    have o : 1 ≤ Real.exp (4 * Real.pi * ((A + D) * g) * v) := Real.one_le_exp (by positivity)
    have re : (((h - b⁻¹ : ℝ) : ℂ) + y * I).re = h - b⁻¹ := by simp
    have im : (((h - b⁻¹ : ℝ) : ℂ) + y * I).im = y := by simp
    rw [re, im, show (b + b⁻¹) / 2 - (h - b⁻¹) = g + b⁻¹ by rw [hg]; ring]
    exact mul_le_mul_of_nonneg_right (le_mul_of_one_le_right (by positivity) o) (Real.exp_pos _).le
  · rw [show -(2 * Real.pi * I * (b : ℂ)⁻¹) = ((-(2 * Real.pi * b⁻¹) : ℝ) : ℂ) * I by push_cast; ring, im_ofReal_mul,
      I_im]
    have : 0 < 2 * Real.pi * b⁻¹ := by positivity
    have : 0 < 2 * Real.pi * (D * g) := by positivity
    linarith
  · rw [show -(2 * Real.pi * I * (b : ℂ)⁻¹) = ((-(2 * Real.pi * b⁻¹) : ℝ) : ℂ) * I by push_cast; ring, im_ofReal_mul,
      I_im]
    have : b⁻¹ < A * (g + b⁻¹) := by nlinarith
    nlinarith

end Complex.Faddeev
