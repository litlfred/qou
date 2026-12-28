import QOU.Transcendental.QCalculus.FigureEightResurgence.StateEqLine
import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelShiftLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelStripBound
import QOU.Transcendental.MathlibExt.HalfStripContour

/-!
# The state integral at `ζ = −1/b`

One step of the chain in `FigureEightResurgence.lean`.

The integral over `Re w = h` diverges at `ζ = −1/b` when `b` is small. The upper half of the line is moved
left by `1/b`, above the poles. There the integrand is known from the shift equation.

Archimedean step: T3 state_neg_eq
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The state integral at `ζ = −1/b` as an integral over a broken line**, for real `b > 0`. -/
theorem state_neg_eq {G : ℂ → ℂ → ℂ} (hG : IsState G) {b h : ℝ} (hb : 0 < b) (hh : h = (1 / 3 + b ^ 2) / (2 * b)) :
    G (-(b : ℂ)⁻¹) b = Complex.HalfStrip.broken (Complex.Faddeev.stateKernel b 0) (h - b⁻¹) h (b / 2)
      (-(2 * Real.pi * I * (b : ℂ)⁻¹)) := by
  have hbc : 0 < (b : ℂ).re := by simpa using hb
  have pi := Real.pi_pos
  have hbi : 0 < b⁻¹ := inv_pos.2 hb
  have h0 : 0 < h := by rw [hh]; positivity
  have Q : ((b : ℂ) + (b : ℂ)⁻¹).re = b + b⁻¹ := by rw [← ofReal_inv, add_re, ofReal_re, ofReal_re]
  have q : (b + b⁻¹) / 2 - h = b⁻¹ / 3 := by rw [hh]; field_simp; ring
  obtain ⟨K, K0, hK⟩ := kernel_strip_bound hb (x₀ := h) (x₁ := h + b⁻¹) h0
  -- the bound in the half strip
  have up : ∀ s : ℂ, h - b⁻¹ ≤ s.re → s.re ≤ h → b / 2 ≤ s.im → ‖Complex.Faddeev.stateKernel b 0 s‖ ≤
      4 * K * Real.exp (-(2 * Real.pi * ((b + b⁻¹) / 2 - s.re) * s.im)) := by
    intro s s1 s2 s3
    have a := kernel_shift_le hb s3
    have k := hK (s.re + b⁻¹) s.im (by linarith) (by linarith)
    rw [show (((s.re + b⁻¹ : ℝ) : ℂ) + s.im * I) = s + (b : ℂ)⁻¹ by
      conv_rhs => rw [← re_add_im s]
      push_cast; ring, abs_of_nonneg (by linarith)] at k
    rw [norm_mul, norm_exp, show -(2 * Real.pi * I * (b : ℂ)⁻¹) * s = ((-(2 * Real.pi * b⁻¹) : ℝ) : ℂ) * (I * s) by
      push_cast; ring, re_ofReal_mul, I_mul_re] at a
    have e := Real.exp_pos (-(2 * Real.pi * b⁻¹) * -s.im)
    calc _ = ‖Complex.Faddeev.stateKernel b 0 s‖ * Real.exp (-(2 * Real.pi * b⁻¹) * -s.im) *
          Real.exp (-(2 * Real.pi * b⁻¹ * s.im)) := by
          rw [mul_assoc, ← Real.exp_add]; ring_nf; rw [Real.exp_zero, mul_one]
      _ ≤ 4 * (K * Real.exp (-(2 * Real.pi * ((b + b⁻¹) / 2 - (s.re + b⁻¹)) * s.im))) *
          Real.exp (-(2 * Real.pi * b⁻¹ * s.im)) := 
          mul_le_mul_of_nonneg_right (a.trans (by gcongr)) (Real.exp_pos _).le
      _ = _ := by rw [← mul_assoc, mul_assoc (4 * K), ← Real.exp_add]; ring_nf
  have dK : ∀ w : ℂ, 0 < w.re ∨ 0 < w.im → DifferentiableAt ℂ (Complex.Faddeev.stateKernel b 0) w := by
    intro w hw
    refine (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ × ℂ => Complex.Faddeev.stateKernel p.2.1 p.1 p.2.2)
      (f := fun w : ℂ => (0, (b : ℂ), w)) (Complex.Faddeev.stateKernel_analyticAt hbc fun m n e => ?_)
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
  have key := Complex.HalfStrip.eq_broken (E := Complex.Faddeev.stateKernel b 0)
    (G := fun z => G (z / (2 * Real.pi * I)) b) (a := h - b⁻¹) (b := h) (v := b / 2) (C := 4 * K)
    (A := 2 * Real.pi * (b⁻¹ / 3)) (B := 2 * Real.pi * (b⁻¹ / 3 + b⁻¹)) (B' := 2 * Real.pi * (b⁻¹ / 3))
    (δ := 2 * Real.pi * (b⁻¹ / 3)) (by linarith) (by positivity) (by positivity) (by positivity) (by positivity)
    (fun z => AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun z : ℂ => (z / (2 * Real.pi * I), (b : ℂ)))
      (hG.ana _ _ hbc) ((analyticAt_id.div analyticAt_const c2).prod analyticAt_const))
    (fun z hz => ?_) ?_ (fun s s1 s2 s3 => (dK s (Or.inr (by linarith))))
    (fun s s1 s2 s3 => (up s s1 s2 s3).trans ?_)
    (fun y hy => (hK h y le_rfl (by linarith)).trans ?_)
    (fun y hy => ?_) (ζ := -(2 * Real.pi * I * (b : ℂ)⁻¹)) ?_ ?_
  · rw [← key]; congr 1; field_simp
  · have z1 : |(z / (2 * Real.pi * I)).re| < b⁻¹ / 3 := by
      refine (abs_re_le_norm _).trans_lt ?_
      rw [norm_div, norm_mul, norm_mul, norm_I, mul_one, Complex.norm_ofNat, norm_real, Real.norm_of_nonneg pi.le,
        div_lt_iff₀ (by positivity)]
      linarith
    simp only
    rw [state_eq_line hG hbc h0 (by rw [Q, q]; exact z1), Complex.Faddeev.lineState]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    simp only [Complex.Faddeev.stateKernel, mul_zero, zero_mul, exp_zero, mul_one]
    congr 2
    field_simp
  · refine continuous_iff_continuousAt.2 fun y => ?_
    exact (dK (h + y * I) (Or.inl (by simpa using h0))).continuousAt.comp (f := fun y : ℝ => (h + y * I : ℂ)) (by fun_prop)
  · gcongr
    · linarith
    · linarith
  · rw [q]
    have := neg_abs_le y
    have t : 0 < 2 * Real.pi * (b⁻¹ / 3) := by positivity
    calc _ ≤ K * Real.exp (2 * Real.pi * (b⁻¹ / 3) * y) := by
          gcongr; nlinarith
      _ ≤ _ := by gcongr; linarith
  · have := up (((h - b⁻¹ : ℝ) : ℂ) + y * I) (by simp) (by simpa using hbi.le) (by simpa using hy.le)
    refine this.trans (le_of_eq ?_)
    simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self, add_zero, add_im,
      mul_im, zero_add]
    congr 3
    linear_combination (2 * Real.pi * y) * q
  · rw [show -(2 * Real.pi * I * (b : ℂ)⁻¹) = ((-(2 * Real.pi * b⁻¹) : ℝ) : ℂ) * I by push_cast; ring, im_ofReal_mul,
      I_im]
    have : 0 < 2 * Real.pi * b⁻¹ := by positivity
    have : 0 < 2 * Real.pi * (b⁻¹ / 3) := by positivity
    linarith
  · rw [show -(2 * Real.pi * I * (b : ℂ)⁻¹) = ((-(2 * Real.pi * b⁻¹) : ℝ) : ℂ) * I by push_cast; ring, im_ofReal_mul,
      I_im]
    have : 0 < 2 * Real.pi * (b⁻¹ / 3) := by positivity
    linarith

end QOU.QCalculus.FigureEightResurgence
