import QOU.Transcendental.MathlibExt.StateHeight.HeightDilog
import QOU.Transcendental.MathlibExt.StateHeight.ImDilogNonneg

/-!
# An upper bound for the height

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 re_height_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- **`Re height(x + iy) ≤ πx|y|/2` for `−1 < x < 0`.** Both sides have the same limit for `y → ±∞` and for `x → −1`. -/
theorem re_height_le {z : ℂ} (h1 : -1 < z.re) (h2 : z.re < 0) : (height z).re ≤ Real.pi * z.re * |z.im| / 2 := by
  have pi := Real.pi_pos
  -- the bound with the sign of the upper half plane
  have up : ∀ z : ℂ, -1 < z.re → z.re < 0 → (height z).re ≤ Real.pi * z.re * z.im / 2 := by
    intro z h1 h2
    have y0 : 0 < (-exp (Real.pi * I * z)).im := by
      rw [show (Real.pi * I * z : ℂ) = ((-(Real.pi * z.im) : ℝ) : ℂ) + ((Real.pi * z.re : ℝ) : ℂ) * I by
        conv_lhs => rw [← re_add_im z]
        push_cast; linear_combination Real.pi * z.im * I_sq, exp_add, ← ofReal_exp, neg_im, im_ofReal_mul,
        exp_ofReal_mul_I_im]
      have := Real.sin_neg_of_neg_of_neg_pi_lt (x := Real.pi * z.re) (by nlinarith) (by nlinarith)
      have := mul_pos_of_neg_of_neg (neg_lt_zero.2 (Real.exp_pos (-(Real.pi * z.im)))) this
      linarith
    have L := im_dilog_nonneg y0
    have e : (height z).re = Real.pi * z.re * z.im / 2 -
        1 / Real.pi * (QOU.MathlibExt.cLiTwoExt (-exp (Real.pi * I * z))).im := by
      rw [height_dilog (abs_lt.2 ⟨h1, by linarith⟩)]
      generalize QOU.MathlibExt.cLiTwoExt (-exp (Real.pi * I * z)) = L
      rw [show (-(Real.pi * I / 4 * z ^ 2) + Real.pi * I / 12 + I / Real.pi * L : ℂ) =
        ((-(Real.pi / 4) : ℝ) : ℂ) * (I * z ^ 2) + ((Real.pi / 12 : ℝ) : ℂ) * I + ((1 / Real.pi : ℝ) : ℂ) * (I * L) by
          push_cast; ring, add_re, add_re, re_ofReal_mul, re_ofReal_mul, re_ofReal_mul, I_mul_re, I_mul_re, I_re, sq, mul_im]
      ring
    rw [e]
    have := mul_nonneg (one_div_nonneg.2 pi.le) L
    linarith
  rcases le_total 0 z.im with h | h
  · rw [abs_of_nonneg h]; exact up z h1 h2
  · have c : height ((starRingEnd ℂ) z) = (starRingEnd ℂ) (height z) := by
      rw [height, height, map_mul, ← QOU.MathlibExt.intervalIntegral_conj]
      congr 1
      refine intervalIntegral.integral_congr fun t ht => ?_
      rw [uIcc_of_le zero_le_one] at ht
      have s := (hasDerivAt_height (z := t * z) (by
        rw [re_ofReal_mul, abs_mul, abs_of_nonneg ht.1]
        have := abs_lt.2 ⟨h1, (by linarith : z.re < 1)⟩
        nlinarith [abs_nonneg z.re, ht.2])).1
      simp only [heightDer]
      rw [← log_conj _ (slitPlane_arg_ne_pi s), map_mul, ← cos_conj]
      simp only [map_div₀, map_mul, conj_ofReal, map_ofNat]
    have := up ((starRingEnd ℂ) z) (by simpa using h1) (by simpa using h2)
    rw [c, conj_re, conj_re, conj_im] at this
    rwa [abs_of_nonpos h]

end Complex.StateHeight
