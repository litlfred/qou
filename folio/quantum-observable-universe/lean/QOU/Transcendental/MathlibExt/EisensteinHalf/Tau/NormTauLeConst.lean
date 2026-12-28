import QOU.Transcendental.MathlibExt.EisensteinHalf.Tau.NormTauLe

/-!
# A double series over a quadrant: `norm_tau_le_const`

A step of `Tau`.

Archimedean step: T2 norm_tau_le_const
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

theorem norm_tau_le_const {b : ℂ} {d : ℝ} (hd : 0 < d) (h1 : d ≤ ‖b‖) (h2 : d ≤ ‖b + I‖) :
    ‖tau b‖ ≤ 1 + 2 / d + Real.pi := by
  have hb : 0 < ‖b‖ := hd.trans_le h1
  have hb' : 0 < ‖b + I‖ := hd.trans_le h2
  have hb0 := norm_pos_iff.1 hb
  have e : 1 + I / b = (b + I) / b := by field_simp
  have t1 : ‖I / (2 * b)‖ ≤ 1 / d / 2 := by
    rw [norm_div, norm_mul, norm_I, Complex.norm_ofNat, div_div]
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  have t2 : ‖I / (2 * (b + I))‖ ≤ 1 / d / 2 := by
    rw [norm_div, norm_mul, norm_I, Complex.norm_ofNat, div_div]
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  have hle : ∀ x y : ℝ, d ≤ y → 0 < x → x ≤ y + 1 → Real.log (x / y) ≤ 1 / d :=
      fun x y hy hx hxy => by
    have hy0 := hd.trans_le hy
    refine (Real.log_le_sub_one_of_pos (div_pos hx hy0)).trans ?_
    rw [sub_le_iff_le_add, div_le_iff₀ hy0]
    have : 1 ≤ 1 / d * y := by rw [one_div, inv_mul_eq_div, le_div_iff₀ hd]; linarith
    nlinarith
  have t3 : ‖log (1 + I / b)‖ ≤ 1 / d + Real.pi := by
    refine (norm_le_abs_re_add_abs_im _).trans (add_le_add ?_ ?_)
    · rw [log_re, e, norm_div, abs_le]
      constructor
      · have := hle ‖b‖ ‖b + I‖ h2 hb (by simpa using norm_sub_le (b + I) I)
        rw [← inv_div ‖b‖ ‖b + I‖, Real.log_inv]; linarith
      · exact hle _ _ h1 hb' (by simpa using norm_add_le b I)
    · rw [log_im]; exact abs_arg_le_pi _
  calc ‖tau b‖ ≤ ‖I / (2 * b)‖ + ‖I / (2 * (b + I))‖ + ‖log (1 + I / b)‖ :=
        (norm_sub_le _ _).trans (by gcongr; exact norm_add_le _ _)
    _ ≤ 1 / d / 2 + 1 / d / 2 + (1 / d + Real.pi) := by gcongr
    _ ≤ _ := by have : 0 < 1 / d := by positivity
                rw [show 2 / d = 2 * (1 / d) by ring]; linarith

end MathlibExt.EisensteinHalf
