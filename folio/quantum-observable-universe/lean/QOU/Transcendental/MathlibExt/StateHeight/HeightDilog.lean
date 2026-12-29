import QOU.Transcendental.MathlibExt.StateHeight.LogOneAddExp
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.HasDerivAtCLiTwoExtPrime
import QOU.Transcendental.QCalculus.LiTwoNegOne

/-!
# The height as a dilogarithm

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 height_dilog
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open QOU.MathlibExt in
/-- **The height in terms of the dilogarithm** on the strip `|Re z| < 1`. -/
theorem height_dilog {z : ℂ} (hz : |z.re| < 1) :
    height z = -(Real.pi * I / 4 * z ^ 2) + Real.pi * I / 12 + I / Real.pi * cLiTwoExt (-exp (Real.pi * I * z)) := by
  have pi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  let S : Set ℂ := {z | |z.re| < 1}
  have eS : S = reLm ⁻¹' Ioo (-1) 1 := by ext w; simp [S, abs_lt]
  have cS : Convex ℝ S := by rw [eS]; exact (convex_Ioo _ _).linear_preimage reLm
  have oS : IsOpen S := isOpen_lt (continuous_abs.comp continuous_re) continuous_const
  -- the argument of the dilogarithm avoids the cut
  have nc : ∀ w ∈ S, -exp (Real.pi * I * w) ∈ notCut := by
    intro w hw
    obtain ⟨x1, x2⟩ := abs_lt.1 (show |w.re| < 1 from hw)
    by_contra h
    have h' : (-exp (Real.pi * I * w)).im = 0 ∧ 1 ≤ (-exp (Real.pi * I * w)).re := by
      simpa only [notCut, mem_setOf_eq, not_or, not_not, not_lt] using h
    rw [show (Real.pi * I * w : ℂ) = ((-(Real.pi * w.im) : ℝ) : ℂ) + ((Real.pi * w.re : ℝ) : ℂ) * I by
      conv_lhs => rw [← re_add_im w]
      push_cast; linear_combination Real.pi * w.im * I_sq, exp_add, ← ofReal_exp, neg_im, neg_re, im_ofReal_mul,
      re_ofReal_mul, exp_ofReal_mul_I_re, exp_ofReal_mul_I_im] at h'
    have p := Real.exp_pos (-(Real.pi * w.im))
    have s : Real.sin (Real.pi * w.re) = 0 := by
      have := h'.1; simpa [p.ne'] using this
    have x0 : Real.pi * w.re = 0 := (Real.sin_eq_zero_iff_of_lt_of_lt (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])).1 s
    have h2 := h'.2
    rw [x0, Real.cos_zero] at h2
    linarith
  have d : ∀ w ∈ S, HasDerivAt (fun w => height w - (-(Real.pi * I / 4 * w ^ 2) + Real.pi * I / 12 +
      I / Real.pi * cLiTwoExt (-exp (Real.pi * I * w)))) 0 w := fun w hw => by
    have e : HasDerivAt (fun w : ℂ => -exp (Real.pi * I * w)) (-(exp (Real.pi * I * w) * (Real.pi * I))) w := by
      simpa using (((hasDerivAt_id w).const_mul (Real.pi * I : ℂ)).cexp).fun_neg
    have l := HasDerivAt.comp (h₂ := cLiTwoExt) (h := fun w : ℂ => -exp (Real.pi * I * w)) w (hasDerivAt_cLiTwoExt' (nc w hw) (neg_ne_zero.2 (exp_ne_zero (Real.pi * I * w)))) e
    refine ((hasDerivAt_height hw).2.1.sub ((((hasDerivAt_pow 2 w).const_mul (Real.pi * I / 4 : ℂ)).neg.add_const _).add
      (l.const_mul (I / Real.pi : ℂ)))).congr_deriv ?_
    rw [sub_neg_eq_add, log_one_add_exp hw]
    have := exp_ne_zero (Real.pi * I * w)
    field_simp
    push_cast
    linear_combination (8 * heightDer w + 4 * Real.pi * w * I) * I_sq
  have c := cS.is_const_of_fderivWithin_eq_zero (𝕜 := ℂ) (f := fun w => height w - (-(Real.pi * I / 4 * w ^ 2) +
    Real.pi * I / 12 + I / Real.pi * cLiTwoExt (-exp (Real.pi * I * w))))
    (fun w hw => (d w hw).differentiableAt.differentiableWithinAt) (fun w hw => by
      rw [fderivWithin_of_isOpen oS hw]; ext; simp [(d w hw).hasFDerivAt.fderiv]) (x := z) (y := 0) hz (by simp [S])
  have z0 : height 0 = 0 := by simp [height]
  simp only [z0, mul_zero, exp_zero, QOU.Archimedean.cLiTwoExt_neg_one] at c
  have k : (I / Real.pi * -((Real.pi : ℂ) ^ 2 / 12) : ℂ) = -(Real.pi * I / 12) := by field_simp
  rw [k] at c
  linear_combination c

end Complex.StateHeight
