/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# The two fifth roots of unity next to one

Archimedean step: T2 `eq_exp_of_pow_five`
-/

set_option autoImplicit false

open Complex

namespace RiemannSurfaceField

/-- The fifth roots of unity whose square has a real part below `-1/4` are `exp (± 2πi/5)`. -/
theorem eq_exp_of_pow_five {l : ℂ} (h5 : l ^ 5 = 1) (h1 : l ≠ 1) (hr : (l ^ 2).re < -1 / 4) :
    (l = exp (2 * Real.pi * I / 5) ∧ 0 < (l ^ 2 + l).im) ∨
      (l = exp (-(2 * Real.pi * I / 5)) ∧ (l ^ 2 + l).im < 0) := by
  have hz := isPrimitiveRoot_exp 5 (by norm_num)
  have h0 : (2 * Real.pi * I / (5 : ℕ) : ℂ) = ((2 * Real.pi / 5 : ℝ) : ℂ) * I := by push_cast; ring
  set z := exp (2 * Real.pi * I / (5 : ℕ)) with hzd
  have hz5 : z ^ 5 = 1 := hz.pow_eq_one
  have hpi := Real.pi_pos
  have hc : 0 < z.re := by
    rw [hzd, h0, exp_ofReal_mul_I_re]
    exact Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hs : 0 < z.im := by
    rw [hzd, h0, exp_ofReal_mul_I_im]
    exact Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  have him : 0 < (z ^ 2 + z).im := by
    rw [pow_two, add_im, mul_im]
    positivity
  have h4 : z ^ 4 = exp (-(2 * Real.pi * I / (5 : ℕ))) := by
    rw [exp_neg, ← hzd]
    exact eq_inv_of_mul_eq_one_left (by rw [← pow_succ, hz5])
  have h4' : z ^ 4 = starRingEnd ℂ z := by
    rw [h4, hzd, ← exp_conj, h0, map_mul, conj_ofReal, conj_I, mul_neg]
  obtain ⟨i, hi, rfl⟩ := hz.eq_pow_of_pow_eq_one h5
  obtain rfl | rfl | rfl | rfl | rfl : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by omega
  · exact absurd (pow_zero z) h1
  · rw [pow_one]
    exact Or.inl ⟨by rw [hzd, Nat.cast_ofNat], him⟩
  · rw [← pow_mul, h4', conj_re] at hr
    linarith
  · rw [show (z ^ 3) ^ 2 = z ^ 5 * z by ring, hz5, one_mul] at hr
    linarith
  · refine Or.inr ⟨by rw [h4, Nat.cast_ofNat], ?_⟩
    rw [h4', ← map_pow, ← map_add, conj_im]
    linarith

end RiemannSurfaceField
