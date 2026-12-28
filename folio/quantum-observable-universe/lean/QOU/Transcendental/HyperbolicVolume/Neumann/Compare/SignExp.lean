import QOU.Core.SignOf
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogAlt

/-!
# The sign of a logarithm and its branch

Archimedean step: T1 signOf_exp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.SignOf

/-- If `c - k π i` is a logarithm of `p`, then the sign between `exp c` and `p` is the parity of `k`. -/
theorem signOf_exp {c p : ℂ} {k : ℤ} (h : exp (c - k * (Real.pi * I)) = p) : signOf (exp c) p = (k : ZMod 2) := by
  have hp : p ≠ 0 := h ▸ exp_ne_zero _
  have hc : exp c = exp (k * (Real.pi * I)) * p := by rw [← h, ← exp_add]; congr 1; ring
  rcases Int.even_or_odd' k with ⟨j, rfl | rfl⟩
  · have : exp ((2 * j : ℤ) * (Real.pi * I)) = 1 := by
      rw [← exp_int_mul_two_pi_mul_I j]; congr 1; push_cast; ring
    rw [hc, this, one_mul, signOf_self]
    push_cast
    rw [show (2 : ZMod 2) = 0 from rfl, zero_mul]
  · have : exp ((2 * j + 1 : ℤ) * (Real.pi * I)) = -1 := by
      rw [show ((2 * j + 1 : ℤ) : ℂ) * (Real.pi * I) = j * (2 * Real.pi * I) + Real.pi * I by push_cast; ring, exp_add, exp_int_mul_two_pi_mul_I,
        exp_pi_mul_I, one_mul]
    rw [hc, this, neg_one_mul, signOf_neg_self two_ne_zero hp]
    push_cast
    rw [show (2 : ZMod 2) = 0 from rfl, zero_mul, zero_add]

end QOU.HyperbolicVolume.Neumann
