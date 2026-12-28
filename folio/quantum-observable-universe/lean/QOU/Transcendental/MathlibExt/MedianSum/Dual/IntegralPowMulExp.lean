import QOU.Transcendental.MathlibExt.MedianSum.Dual.RayEqS

/-!
# Ray integrals of a function with a second expansion at `0`: `integral_pow_mul_exp`

A step of `Dual`.

Archimedean step: T2 integral_pow_mul_exp
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem integral_pow_mul_exp {a : ℂ} (ha : 0 < a.re) (n : ℕ) :
    ∫ s in Ioi (0 : ℝ), exp (-(a * s)) * (s : ℂ) ^ n = n.factorial / a ^ (n + 1) := by
  have h := integral_cpow_mul_exp_neg_mul_of_re_pos (a := (n : ℂ) + 1) (r := a)
    (by simp; positivity) ha
  have ha0 : a ≠ 0 := fun h => by simp [h] at ha
  rw [Gamma_nat_eq_factorial, cpow_neg, show (n : ℂ) + 1 = ((n + 1 : ℕ) : ℂ) by push_cast; rfl,
    cpow_natCast] at h
  rw [div_eq_inv_mul, ← h]
  refine setIntegral_congr_fun measurableSet_Ioi fun s _ => ?_
  rw [show ((n + 1 : ℕ) : ℂ) - 1 = n by push_cast; ring, cpow_natCast, mul_comm]

end MathlibExt.MedianSum
