import QOU.Transcendental.MathlibExt.StateHeight.IntegralHeight
import QOU.Transcendental.QCalculus.FigureEightResurgence.NormKernelLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.OneSubDivSinh

/-!
# The size of the state integrand for real b

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 norm_stateKernel_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open QOU.QCalculus.FigureEightResurgence in
/-- **For real `b` the size of the state integrand is `e^{Re height(z)/b²}`** up to a bounded factor, where
`z = 2bw − 1 − b²` and `|Re z| < 1`. -/
theorem norm_stateKernel_le {b : ℝ} (hb : 0 < b) {z w : ℂ} (hz : |z.re| < 1) (hw : 2 * b * w = 1 + b ^ 2 + z) :
    ‖nrm b * Complex.Faddeev.stateKernel b 0 w‖ ≤
      Real.exp ((height z).re / b ^ 2 + b ^ 2 * ‖tan (Real.pi * (|z.re| : ℝ) / 2)‖) := by
  have τ0 : 0 < b ^ 2 := by positivity
  obtain ⟨i1, v1⟩ := integral_height hz
  obtain ⟨i2, v2⟩ := integral_sinh_ratio (z := ((|z.re| : ℝ) : ℂ)) (by rwa [ofReal_re, abs_abs])
  have re1 : ∀ s : ℝ, ((z - sinh (z * s) / Real.sinh s) / s ^ 2).re =
      (z.re - Real.sinh (z.re * s) * Real.cos (z.im * s) / Real.sinh s) / s ^ 2 := fun s => by
    have e : z * s = ((z.re * s : ℝ) : ℂ) + ((z.im * s : ℝ) : ℂ) * I := by
      conv_lhs => rw [← re_add_im z]
      push_cast; ring
    rw [show (s : ℂ) ^ 2 = ((s ^ 2 : ℝ) : ℂ) by push_cast; ring, div_ofReal_re, sub_re, div_ofReal_re, e, sinh_add,
      cosh_mul_I, sinh_mul_I, ← ofReal_sinh, ← ofReal_cos, ← ofReal_cosh, ← ofReal_sin, add_re, ← ofReal_mul, ofReal_re,
      re_ofReal_mul, re_ofReal_mul, I_re, mul_zero, mul_zero, add_zero]
  have re2 : ∀ s : ℝ, (sinh (((|z.re| : ℝ) : ℂ) * s) / Real.sinh s).re = Real.sinh (|z.re| * s) / Real.sinh s := fun s => by
    rw [div_ofReal_re, ← ofReal_mul, ← ofReal_sinh, ofReal_re]
  have j1 : IntegrableOn (fun s : ℝ => (z.re - Real.sinh (z.re * s) * Real.cos (z.im * s) / Real.sinh s) / s ^ 2) (Ioi 0) :=
    (funext re1) ▸ reCLM.integrable_comp i1
  have j2 : IntegrableOn (fun s : ℝ => Real.sinh (|z.re| * s) / Real.sinh s) (Ioi 0) :=
    (funext re2) ▸ reCLM.integrable_comp i2
  have w1 : ∫ s in Ioi (0 : ℝ), (z.re - Real.sinh (z.re * s) * Real.cos (z.im * s) / Real.sinh s) / s ^ 2 = (height z).re := by
    rw [← v1, ← funext re1]; exact reCLM.integral_comp_comm i1
  have w2 : ∫ s in Ioi (0 : ℝ), Real.sinh (|z.re| * s) / Real.sinh s ≤ 2 * ‖tan (Real.pi * (|z.re| : ℝ) / 2)‖ := by
    have h : ∫ s in Ioi (0 : ℝ), Real.sinh (|z.re| * s) / Real.sinh s =
        (Real.pi / 2 * tan (Real.pi * ((|z.re| : ℝ) : ℂ) / 2)).re := by
      rw [← v2, ← funext re2]; exact reCLM.integral_comp_comm i2
    rw [h]
    refine (re_le_norm _).trans ?_
    rw [norm_mul, norm_div, norm_real, norm_ofNat, Real.norm_of_nonneg Real.pi_pos.le]
    exact mul_le_mul_of_nonneg_right (by have := Real.pi_le_four; linarith) (norm_nonneg _)
  have key := norm_kernel_le hb (y := z.re) (ω := z.im) (w := w) (by linarith)
    (by rw [hw, add_assoc (1 + (b : ℂ) ^ 2), re_add_im]) ((j1.const_mul (1 / b ^ 2)).add (j2.const_mul (b ^ 2 / 2))) fun s hs => ?_
  · refine key.trans (Real.exp_le_exp.2 ?_)
    simp only [Pi.add_apply]
    rw [integral_add (j1.const_mul _) (j2.const_mul _), integral_const_mul, integral_const_mul, w1]
    have := mul_le_mul_of_nonneg_left w2 (by positivity : 0 ≤ b ^ 2 / 2)
    rw [one_div_mul_eq_div]; linarith
  · have S := Real.sinh_pos_iff.2 hs
    have r0 : 0 < b ^ 2 * s := by positivity
    have T := Real.sinh_pos_iff.2 r0
    obtain ⟨h1, h2⟩ := one_sub_div_sinh r0
    have a1 : |Real.sinh (z.re * s) * Real.cos (z.im * s)| ≤ Real.sinh (|z.re| * s) := by
      rw [abs_mul]
      refine (mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _)).trans ?_
      rw [Real.abs_sinh, abs_mul, abs_of_pos hs]
    simp only [Pi.add_apply]
    generalize Real.sinh (z.re * s) * Real.cos (z.im * s) = p at *
    generalize Real.sinh (|z.re| * s) = m at *
    have e : z.re / (b ^ 2 * s ^ 2) - p / (s * Real.sinh (b ^ 2 * s) * Real.sinh s) =
        1 / b ^ 2 * ((z.re - p / Real.sinh s) / s ^ 2) +
          p * ((1 - b ^ 2 * s / Real.sinh (b ^ 2 * s)) / (b ^ 2 * s ^ 2 * Real.sinh s)) := by
      field_simp; ring
    have e2 : b ^ 2 / 2 * (m / Real.sinh s) = m * ((b ^ 2 * s) ^ 2 / 2 / (b ^ 2 * s ^ 2 * Real.sinh s)) := by
      field_simp
    rw [e, e2]
    refine add_le_add le_rfl ?_
    have h3 : 0 ≤ (1 - b ^ 2 * s / Real.sinh (b ^ 2 * s)) / (b ^ 2 * s ^ 2 * Real.sinh s) := by positivity
    have m0 : 0 ≤ m := (abs_nonneg p).trans a1
    exact mul_le_mul ((le_abs_self p).trans a1) (by gcongr) h3 m0

end Complex.StateHeight
