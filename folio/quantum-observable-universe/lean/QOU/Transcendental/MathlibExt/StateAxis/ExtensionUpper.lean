import QOU.Transcendental.MathlibExt.StateAxis.DilogArg
import QOU.Transcendental.MathlibExt.StateAxis.QPochHalfReal
import QOU.Transcendental.MathlibExt.StateAxis.QPochSmall
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionEqDiv

/-!
# Faddeev's function above the real axis

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 extension_upper
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev MathlibExt.QPochhammerTheta QOU.MathlibExt in
/-- **For `b² = it` Faddeev's function is `e^{Li₂(−e^{πiz})/(2πt)}` in size**, up to bounded factors, above the real axis and
to the left of `Re z = 1`. To the left of `Re z = 1/2` this holds in both directions. -/
theorem extension_upper {t : ℝ} (ht : 0 < t) (h1 : 2 * Real.pi * t ≤ 1) {b w z : ℂ} (hr : 0 < b.re) (hb : b ^ 2 = t * I)
    (hw : 2 * b * w = 1 + b ^ 2 + z) (hy : 0 ≤ z.im) :
    (z.re ≤ 1 → ‖extension b w‖ ≤ Real.exp 18 * Real.exp ((cLiTwo (-exp (Real.pi * I * z))).re / (2 * Real.pi * t))) ∧
    (2 * t ≤ Real.pi * (1 - z.re) →
      Real.exp ((cLiTwo (-exp (Real.pi * I * z))).re / (2 * Real.pi * t)) ≤ 2 * Real.exp 16 * ‖extension b w‖) := by
  have pi := Real.pi_pos
  have pi2 := Real.two_le_pi
  obtain ⟨a1, a2, a3, a4⟩ := dilog_arg ht hb hw
  have hi : 0 < b.im := by
    have := congrArg im hb
    rw [sq, mul_im, im_ofReal_mul, I_im] at this
    by_contra h
    nlinarith
  have hY : ‖-exp (Real.pi * I * z)‖ ≤ 1 := by
    rw [norm_neg, norm_exp, show (Real.pi * I * z : ℂ) = ((Real.pi : ℝ) : ℂ) * (I * z) by ring, re_ofReal_mul, I_mul_re,
      Real.exp_le_one_iff]
    nlinarith
  obtain ⟨r, hr1, hr2⟩ := qPoch_half_real (h := 2 * Real.pi * t) (by positivity) h1 hY
  rw [← a1, ← a2] at hr1
  have E := extension_eq_div hr hi (w := w) (by rw [hr1]; exact exp_ne_zero _)
  have hq : ‖dualNome b‖ ≤ 1 / 2 := by
    rw [a3]
    have : 1 ≤ 2 * Real.pi / t := by rw [le_div_iff₀ ht]; nlinarith
    have h2 := Real.exp_le_exp.2 (neg_le_neg this)
    have h3 : Real.exp (-1) ≤ 1 / 2 := by
      rw [Real.exp_neg, one_div]; exact inv_anti₀ two_pos (by linarith [Real.add_one_le_exp (1 : ℝ)])
    exact h2.trans h3
  obtain ⟨s1, s2⟩ := qPoch_small (u := dualNome b * expMul b⁻¹ w) hq
  have N : ‖extension b w‖ = ‖qPochInf (dualNome b * expMul b⁻¹ w) (dualNome b)‖ *
      Real.exp ((cLiTwo (-exp (Real.pi * I * z))).re / (2 * Real.pi * t) + r.re) := by
    rw [E, hr1, norm_div, norm_exp, div_eq_mul_inv, ← Real.exp_neg]
    congr 2
    rw [sub_re, neg_re, div_ofReal_re]; ring
  have r1 := abs_le.1 ((abs_re_le_norm r).trans hr2)
  refine ⟨fun hx => ?_, fun hx => ?_⟩
  · have k := s1 (by rw [a4, Real.exp_le_one_iff, neg_nonpos]; have : 0 ≤ 1 - z.re := by linarith
                     positivity)
    rw [N]
    calc _ ≤ Real.exp 2 * Real.exp ((cLiTwo (-exp (Real.pi * I * z))).re / (2 * Real.pi * t) + 16) := by gcongr; exact r1.2
      _ = _ := by rw [← Real.exp_add, ← Real.exp_add]; ring_nf
  · have k := s2 (by
      rw [a4]
      have h2 : 2 ≤ Real.pi * (1 - z.re) / t := by rw [le_div_iff₀ ht]; exact hx
      refine (Real.exp_le_exp.2 (neg_le_neg h2)).trans ?_
      rw [Real.exp_neg, one_div]
      refine inv_anti₀ (by norm_num) ?_
      have := Real.quadratic_le_exp_of_nonneg (x := 2) (by norm_num)
      have e : Real.exp 2 = Real.exp 1 * Real.exp 1 := by rw [← Real.exp_add]; norm_num
      nlinarith [Real.exp_one_gt_d9])
    rw [N]
    calc _ = 2 * Real.exp 16 * (1 / 2 * Real.exp ((cLiTwo (-exp (Real.pi * I * z))).re / (2 * Real.pi * t) + -16)) := by
          rw [Real.exp_add, Real.exp_neg]; field_simp
      _ ≤ _ := by gcongr; exact r1.1

end Complex.StateAxis
