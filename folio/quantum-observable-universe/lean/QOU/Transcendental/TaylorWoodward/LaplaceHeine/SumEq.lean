/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LaplaceHeine.HalfRe

set_option autoImplicit false

/-!
# The Laplace–Heine asymptotics of the Legendre polynomials: `sum_eq`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

/-- the boundary value in closed form -/
theorem sum_eq {θ : ℝ} (h0 : 0 < θ) (h1 : θ < Real.pi) {s : ℂ}
    (hs : s ^ 2 * (1 - Complex.exp ((-2 * θ : ℝ) * Complex.I)) = 1) (hr : 0 ≤ s.re) :
    s = ((√(2 * Real.sin θ))⁻¹ : ℝ) * Complex.exp ((θ / 2 - Real.pi / 4 : ℝ) * Complex.I) := by
  have p : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi h0 h1
  set t : ℂ := ((√(2 * Real.sin θ))⁻¹ : ℝ) * Complex.exp ((θ / 2 - Real.pi / 4 : ℝ) * Complex.I) with ht
  have q : 0 < √(2 * Real.sin θ) := Real.sqrt_pos.2 (by linarith)
  have t2 : t ^ 2 * (1 - Complex.exp ((-2 * θ : ℝ) * Complex.I)) = 1 := by
    rw [ht, mul_pow, ← Complex.exp_nat_mul]
    have a : ((2 : ℕ) : ℂ) * (((θ / 2 - Real.pi / 4 : ℝ) : ℂ) * Complex.I) = ((θ - Real.pi / 2 : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    have b : (((√(2 * Real.sin θ))⁻¹ : ℝ) : ℂ) ^ 2 = (((2 * Real.sin θ)⁻¹ : ℝ) : ℂ) := by
      rw [← Complex.ofReal_pow, inv_pow, Real.sq_sqrt (by linarith)]
    rw [a, b, mul_assoc, mul_sub, mul_one, ← Complex.exp_add]
    have c : ((θ - Real.pi / 2 : ℝ) : ℂ) * Complex.I + ((-2 * θ : ℝ) : ℂ) * Complex.I =
        ((-(θ + Real.pi / 2) : ℝ) : ℂ) * Complex.I := by push_cast; ring
    have d : Complex.exp (((θ - Real.pi / 2 : ℝ) : ℂ) * Complex.I) - Complex.exp (((-(θ + Real.pi / 2) : ℝ) : ℂ) * Complex.I) =
        ((2 * Real.sin θ : ℝ) : ℂ) := by
      apply Complex.ext
      · rw [Complex.sub_re, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_re, Complex.ofReal_re, Real.cos_neg,
          Real.cos_sub_pi_div_two, Real.cos_add_pi_div_two]; ring
      · rw [Complex.sub_im, Complex.exp_ofReal_mul_I_im, Complex.exp_ofReal_mul_I_im, Complex.ofReal_im, Real.sin_neg,
          Real.sin_sub_pi_div_two, Real.sin_add_pi_div_two]; ring
    rw [c, d, ← Complex.ofReal_mul, inv_mul_cancel₀ (by linarith), Complex.ofReal_one]
  have tr : 0 < t.re := by
    rw [ht, Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re]
    exact mul_pos (inv_pos.2 q) (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩)
  have ne : (1 - Complex.exp ((-2 * θ : ℝ) * Complex.I)) ≠ 0 := fun h => by rw [h, mul_zero] at hs; exact zero_ne_one hs
  have sq : s ^ 2 = t ^ 2 := mul_right_cancel₀ ne (hs.trans t2.symm)
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 sq with h | h
  · exact h
  · rw [h, Complex.neg_re] at hr; linarith

end

end MathlibExt.LegendreSum
