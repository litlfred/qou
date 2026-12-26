import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# The triangle with the vertices `0, 1, w`

For `w` in the upper half-plane the triangle `0, 1, w` has the angles `arg w`, `arg (1 / (1 - w))`, `arg ((w - 1) / w)`.

Archimedean step: T3 shape_triangle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

/-- **The angle sum and the sine law** in the triangle `0, 1, w`. -/
theorem shape_triangle {w : ℂ} (hw : 0 < w.im) :
    (0 < (1 / (1 - w)).im ∧ 0 < ((w - 1) / w).im) ∧
    Complex.arg w + Complex.arg (1 / (1 - w)) + Complex.arg ((w - 1) / w) = Real.pi ∧
      Real.sin (Complex.arg (1 / (1 - w))) / Real.sin (Complex.arg ((w - 1) / w)) = ‖w‖ := by
  have h0 : w ≠ 0 := by rintro rfl; simp at hw
  have h1 : 1 - w ≠ 0 := fun h => by
    have := congrArg Complex.im h
    simp at this
    exact hw.ne' this
  have h1' : w - 1 ≠ 0 := fun h => h1 (by linear_combination -h)
  have n0 : 0 < Complex.normSq w := Complex.normSq_pos.2 h0
  have n1 : 0 < Complex.normSq (1 - w) := Complex.normSq_pos.2 h1
  have i1 : (1 / (1 - w)).im = w.im / Complex.normSq (1 - w) := by
    rw [one_div, Complex.inv_im]
    simp
  have i2 : ((w - 1) / w).im = w.im / Complex.normSq w := by
    rw [show (w - 1) / w = 1 - w⁻¹ by rw [sub_div, div_self h0, one_div], Complex.sub_im, Complex.inv_im]
    simp [neg_div]
  have p1 : 0 < (1 / (1 - w)).im := by rw [i1]; exact div_pos hw n1
  have p2 : 0 < ((w - 1) / w).im := by rw [i2]; exact div_pos hw n0
  refine ⟨⟨p1, p2⟩, ?_, ?_⟩
  · have b : ∀ v : ℂ, 0 < v.im → 0 < Complex.arg v ∧ Complex.arg v < Real.pi := fun v hv =>
      ⟨(Complex.arg_nonneg_iff.2 hv.le).lt_of_ne fun h => hv.ne' (Complex.arg_eq_zero_iff.1 h.symm).2,
        Complex.arg_lt_pi_iff.2 (.inr hv.ne')⟩
    have a0 := b w hw
    have a1 := b _ p1
    have a2 := b _ p2
    have hprod : w * (1 / (1 - w)) * ((w - 1) / w) = -1 := by
      rw [show (w - 1) = -(1 - w) by ring, neg_div, mul_neg, mul_assoc, one_div, mul_comm w, mul_assoc,
        div_mul_cancel₀ _ h0, inv_mul_cancel₀ h1]
    have hang : ((Complex.arg w + Complex.arg (1 / (1 - w)) + Complex.arg ((w - 1) / w) : ℝ) : Real.Angle) =
        (Real.pi : ℝ) := by
      rw [← Complex.arg_neg_one, ← hprod, Complex.arg_mul_coe_angle
        (mul_ne_zero h0 (one_div_ne_zero h1)) (div_ne_zero h1' h0),
        Complex.arg_mul_coe_angle h0 (one_div_ne_zero h1)]
      rfl
    obtain ⟨m, hm⟩ := Real.Angle.angle_eq_iff_two_pi_dvd_sub.1 hang
    have hpi := Real.pi_pos
    have m1 : (-1 : ℝ) < m := by
      by_contra hc
      push_neg at hc
      nlinarith
    have m2 : (m : ℝ) < 1 := by
      by_contra hc
      push_neg at hc
      nlinarith
    have : m = 0 := by
      have h3 : (-1 : ℤ) < m := by exact_mod_cast m1
      have h4 : m < (1 : ℤ) := by exact_mod_cast m2
      omega
    rw [this, Int.cast_zero, mul_zero] at hm
    linarith
  · have q0 : ‖w‖ ≠ 0 := norm_ne_zero_iff.2 h0
    have q1 : ‖1 - w‖ ≠ 0 := norm_ne_zero_iff.2 h1
    rw [Complex.sin_arg, Complex.sin_arg, i1, i2, norm_div, norm_div, norm_one, norm_sub_rev w 1,
      Complex.normSq_eq_norm_sq, Complex.normSq_eq_norm_sq, div_eq_iff (by positivity)]
    have : w.im ≠ 0 := hw.ne'
    field_simp

end QOU.HyperbolicVolume.Angled
