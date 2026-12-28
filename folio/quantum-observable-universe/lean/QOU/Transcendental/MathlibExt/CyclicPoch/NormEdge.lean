import QOU.Transcendental.MathlibExt.CyclicPoch.InterpReflect

/-!
# The size of the interpolation on the line `Re z = -1/2`

Archimedean step: T3 norm_interp_edge
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex ComplexConjugate

/-- `|interp (-1/2 + iy)|² (1 + e^{-2πy}) = N` for every real `y`: the reflection formula on its line of symmetry. -/
theorem norm_interp_edge {N : ℕ} (hN : N ≠ 0) (y : ℝ) :
    ‖interp N (-(1 / 2) + y * I)‖ ^ 2 * (1 + Real.exp (-(2 * Real.pi * y))) = N := by
  have h := interp_reflect hN (z := -(1 / 2) - y * I) (by norm_num) (by norm_num)
  have c2 : conj (2 : ℂ) = 2 := by rw [← ofReal_ofNat, conj_ofReal]
  have e1 : -1 - (-(1 / 2) - y * I) = -(1 / 2) + y * I := by ring
  have e2 : conj (-(1 / 2) - y * I : ℂ) = -(1 / 2) + y * I := by simp [c2]
  have e3 : cexp (-(2 * Real.pi * I * (-(1 / 2) - y * I))) = -(Real.exp (-(2 * Real.pi * y)) : ℂ) := by
    rw [show -(2 * Real.pi * I * (-(1 / 2) - y * I)) = Real.pi * I + ((-(2 * Real.pi * y) : ℝ) : ℂ) by
      push_cast; linear_combination 2 * Real.pi * y * I_mul_I, exp_add, exp_pi_mul_I, ← ofReal_exp]; ring
  rw [e1, e2, e3, mul_conj, normSq_eq_norm_sq, sub_neg_eq_add] at h
  exact_mod_cast h

end QOU.MathlibExt.CyclicPoch
