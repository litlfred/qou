import QOU.Transcendental.MathlibExt.StateAxis.BentStripLe
import QOU.Transcendental.MathlibExt.StateAxis.AxisDiff
import QOU.Transcendental.MathlibExt.StateAxis.AxisRightLine
import QOU.Transcendental.MathlibExt.PowerStateExtension.IsPowerEq
import QOU.Transcendental.MathlibExt.HalfStripContour

/-!
# The state integral at zeta = -1/b over the bent path

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_eq
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- **The analytic state integral of `5₂` at `ζ = −1/b`, `b² = it`, as an integral over a broken line**: the upper half of the line
`Re w = (t + c)/(4β)` is moved left by `1/(8β)`, above height `(t + c)/(4β)`. Here `1/4 < c < 1/2` and `β = Re b`. -/
theorem bent_eq {G : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) {t : ℝ} (ht : 0 < t) (t1 : 2 * Real.pi * t ≤ 1) {b : ℂ} (hr : 0 < b.re)
    (hb : b ^ 2 = t * I) {c : ℝ} (c0 : 1 / 4 < c) (c1 : c < 1 / 2) {h₁ h₂ : ℝ} (e1 : h₁ = (t + c - 1 / 2) / (4 * b.re))
    (e2 : h₂ = (t + c) / (4 * b.re)) :
    G (-b⁻¹) b = Complex.HalfStrip.broken (powKernel 2 1 b 0) h₁ h₂ h₂ (-(2 * Real.pi * I * b⁻¹)) := by
  have pi := Real.pi_pos
  obtain ⟨eb, et⟩ := axis_root ht hb
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  have tt : t < 1 := by nlinarith [Real.two_le_pi]
  obtain ⟨n, inv, -⟩ := axis_inv ht tt hr hb
  obtain ⟨β, hβ⟩ : ∃ β, β = b.re := ⟨_, rfl⟩
  obtain ⟨C₁, C10, hC⟩ := bent_strip_le ht t1 hr hb
  rw [← hβ] at e1 e2 inv et hC
  have β0 : 0 < β := hβ ▸ hr
  have f1 : 4 * β * h₁ = t + c - 1 / 2 := by rw [e1]; field_simp
  have f2 : 4 * β * h₂ = t + c := by rw [e2]; field_simp
  have h20 : 0 < h₂ := by rw [e2]; positivity
  have h12 : h₁ ≤ h₂ := by rw [e1, e2]; gcongr; linarith
  obtain ⟨d, hd⟩ : ∃ d, d = (1 - c) / (4 * β) := ⟨_, rfl⟩
  have d0 : 0 < d := by rw [hd]; apply div_pos <;> linarith
  have gap : (b + b⁻¹).re / 2 - h₂ = d := by
    rw [add_re, inv, ← hβ, hd, e2, ← et]; field_simp; ring
  obtain ⟨C₃, C30, right⟩ := axis_right_line hr h20 (d := d) (A := 2) (D := 1) (by rw [gap]; push_cast; linarith)
    (by rw [gap]; push_cast; linarith) d0
  have half : ∀ s : ℂ, h₁ ≤ s.re → s.re ≤ h₂ → h₂ ≤ s.im →
      ‖powKernel 2 1 b 0 s‖ ≤ C₁ * Real.exp (-(Real.pi * (1 + t - 4 * β * s.re) / β * s.im)) := fun s s1 s2 s3 => by
    have a1 : 4 * β * h₁ ≤ 4 * β * s.re := by gcongr
    have a2 : 4 * β * s.re ≤ 4 * β * h₂ := by gcongr
    have a3 : 4 * β * h₂ ≤ 4 * β * s.im := by gcongr
    exact hC s (by linarith) (by linarith) (by linarith)
  have dK : ∀ w : ℂ, 0 < w.re ∨ 0 ≤ 2 * β * (w.re + w.im) - t → DifferentiableAt ℂ (powKernel 2 1 b 0) w := by
    rw [hβ]; exact fun w hw => axis_diff 2 1 ht hb hr hw
  have c2 : (2 * Real.pi * I : ℂ) ≠ 0 := two_pi_I_ne_zero
  have key := Complex.HalfStrip.eq_broken (E := powKernel 2 1 b 0)
    (G := fun z => G (z / (2 * Real.pi * I)) b) (a := h₁) (b := h₂) (v := h₂) (C := C₁ + C₃)
    (A := 2 * Real.pi * d) (B := Real.pi * (3 / 2 - c) / β) (B' := Real.pi * (1 - c) / β)
    (δ := 2 * Real.pi * d) h12 (by positivity) (div_pos (mul_pos pi (by linarith)) β0) (div_pos (mul_pos pi (by linarith)) β0)
    (by positivity)
    (fun z => AnalyticAt.comp' (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun z : ℂ => (z / (2 * Real.pi * I), b))
      (hG.ana _ _ hr n) ((analyticAt_id.div analyticAt_const c2).prod analyticAt_const))
    (fun z hz => ?_) ?_ (fun s s1 s2 s3 => dK s (Or.inr ?_))
    (fun s s1 s2 s3 => (half s s1 s2 s3).trans ?_)
    (fun y hy => (right y).trans ?_)
    (fun y hy => ?_) (ζ := -(2 * Real.pi * I * b⁻¹)) ?_ ?_
  · rw [← key]; congr 1; field_simp
  · have z1 : |(z / (2 * Real.pi * I)).re| < d := by
      refine (abs_re_le_norm _).trans_lt ?_
      rw [norm_div, norm_mul, norm_mul, norm_I, mul_one, Complex.norm_ofNat, norm_real, Real.norm_of_nonneg pi.le,
        div_lt_iff₀ (by positivity)]
      linarith
    have z2 := abs_lt.1 z1
    simp only
    rw [isPower_eq hG hr n h20 (by rw [InStrip, gap]; push_cast; exact ⟨by linarith, by linarith⟩), powLine]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    simp only [powKernel, mul_zero, zero_mul, exp_zero, mul_one]
    congr 2
    field_simp
  · refine continuous_iff_continuousAt.2 fun y => ?_
    exact (dK (h₂ + y * I) (Or.inl (by simpa using h20))).continuousAt.comp (f := fun y : ℝ => (h₂ + y * I : ℂ)) (by fun_prop)
  · have a1 : 4 * β * h₁ ≤ 4 * β * s.re := by gcongr
    have a3 : 4 * β * h₂ ≤ 4 * β * s.im := by gcongr
    linarith
  · have a2 : 4 * β * s.re ≤ 4 * β * h₂ := by gcongr
    have s0 : 0 < s.im := h20.trans_le s3
    refine mul_le_mul (by linarith) (Real.exp_le_exp.2 (neg_le_neg ?_)) (Real.exp_pos _).le (by positivity)
    exact mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (by linarith) pi.le) β0.le) s0.le
  · gcongr; linarith
  · have := half (h₁ + y * I) (by simp) (by simpa using h12) (by simpa using hy.le)
    refine this.trans ?_
    have re : ((h₁ : ℂ) + y * I).re = h₁ := by simp
    have im : ((h₁ : ℂ) + y * I).im = y := by simp
    have y0 : 0 < y := h20.trans hy
    rw [re, im, f1, show 1 + t - (t + c - 1 / 2) = 3 / 2 - c by ring]
    gcongr; linarith
  · rw [show -(2 * Real.pi * I * b⁻¹) = ((-(2 * Real.pi) : ℝ) : ℂ) * (I * b⁻¹) by push_cast; ring, im_ofReal_mul,
      I_mul_im, inv]
    have : 0 < 2 * Real.pi * (1 / (2 * β)) := by positivity
    have : 0 < 2 * Real.pi * d := by positivity
    linarith
  · rw [show -(2 * Real.pi * I * b⁻¹) = ((-(2 * Real.pi) : ℝ) : ℂ) * (I * b⁻¹) by push_cast; ring, im_ofReal_mul,
      I_mul_im, inv, show -(2 * Real.pi) * (1 / (2 * β)) = -(Real.pi * 1 / β) by field_simp, neg_lt_neg_iff]
    gcongr; linarith

end Complex.StateAxis
