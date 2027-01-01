import QOU.Transcendental.MathlibExt.CyclicPoch.NormEdge
import QOU.Transcendental.MassTheory.FiveTwoVolume.EdgeShift

/-!
# The vertical sides of the contour

Archimedean step: T3 norm_integrand_shift_le
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex _root_.MathlibExt.CyclicPoch

/-- On `Re z = -1/2` the difference of the integrand at `z + 1` and `z` is at most `2 N^{3/2} (1 + e^{2πy})^{1/2}`, with no exponential
growth in `N`; here in squared form. -/
theorem norm_integrand_shift_le {N : ℕ} (hN : N ≠ 0) (y : ℝ) :
    ‖integrand N (1 / 2 + y * I) - integrand N (-(1 / 2) + y * I)‖ ^ 2 ≤ 4 * N ^ 3 * (1 + Real.exp (2 * Real.pi * y)) := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have h := integrand_shift hN (z := -(1 / 2) + y * I) (by norm_num) (by norm_num)
  rw [show (-(1 / 2) + y * I + 1 : ℂ) = 1 / 2 + y * I by ring] at h
  obtain ⟨t, ht⟩ : ∃ t : ℝ, t = Real.exp (-(2 * Real.pi * y)) := ⟨_, rfl⟩
  have ht0 : 0 < t := ht ▸ Real.exp_pos _
  have hti : Real.exp (2 * Real.pi * y) = t⁻¹ := by rw [ht, ← Real.exp_neg, neg_neg]
  have e3 : cexp (2 * Real.pi * I * (-(1 / 2) + y * I)) = -(t : ℂ) := by
    rw [show 2 * Real.pi * I * (-(1 / 2) + y * I) = -(Real.pi * I) + ((-(2 * Real.pi * y) : ℝ) : ℂ) by
      push_cast; linear_combination 2 * Real.pi * y * I_mul_I, exp_add, exp_neg, exp_pi_mul_I, ← ofReal_exp, ht]; norm_num
  have e4 : cexp (-(2 * Real.pi * I * (-(1 / 2) + y * I))) = -(t : ℂ)⁻¹ := by rw [exp_neg, e3, inv_neg]
  have e5 : ‖gauss N (-(1 / 2) + y * I)‖ ^ 2 = t := by
    rw [gauss, norm_exp, ← Real.exp_nat_mul, ht]
    congr 1
    have : Real.pi * I * (-(1 / 2) + y * I) - 2 * Real.pi * I / N * ((-(1 / 2) + y * I) * (-(1 / 2) + y * I + 1) / 2) =
        ((-(Real.pi * y) : ℝ) : ℂ) + ((-(Real.pi / 2) + Real.pi / N * (1 / 4 + y ^ 2) : ℝ) : ℂ) * I := by
      push_cast; field_simp
      linear_combination (16 * y * N - 16 * I * y ^ 2) * I_mul_I
    rw [this, add_re, ofReal_re, re_ofReal_mul, I_re]; push_cast; ring
  have e6 := norm_interp_edge hN y
  rw [← ht] at e6
  rw [h, e3, e4, edge, norm_mul, norm_mul, norm_pow, hti]
  have e7 : (((1 - -(t : ℂ)) ^ 3 * -(t : ℂ)⁻¹ + 1) / (1 - -(t : ℂ))) = (((-(1 + t) ^ 3 + t) / (t * (1 + t)) : ℝ) : ℂ) := by
    have : (t : ℂ) ≠ 0 := by exact_mod_cast ht0.ne'
    have : (1 + t : ℂ) ≠ 0 := by exact_mod_cast (by positivity : (0 : ℝ) < 1 + t).ne'
    push_cast; rw [sub_neg_eq_add]; field_simp
  rw [e7, norm_real, Real.norm_eq_abs, mul_pow, mul_pow, e5, sq_abs]
  set g := ‖interp N (-(1 / 2) + y * I)‖
  have e8 : (g ^ 3) ^ 2 = (N / (1 + t)) ^ 3 := by rw [← e6, mul_div_assoc, div_self (by positivity), mul_one]; ring
  rw [e8]
  have e9 : (-(1 + t) ^ 3 + t) ^ 2 ≤ 4 * (1 + t) ^ 6 := by
    have a : t ≤ (1 + t) ^ 3 := by nlinarith [pow_pos ht0 2, pow_pos ht0 3]
    nlinarith [pow_pos (by positivity : 0 < 1 + t) 3]
  calc t * (N / (1 + t)) ^ 3 * ((-(1 + t) ^ 3 + t) / (t * (1 + t))) ^ 2
      = N ^ 3 / (t * (1 + t) ^ 5) * (-(1 + t) ^ 3 + t) ^ 2 := by field_simp
    _ ≤ N ^ 3 / (t * (1 + t) ^ 5) * (4 * (1 + t) ^ 6) := by gcongr
    _ = _ := by field_simp; ring

end QOU.Mass.FiveTwoVolume
