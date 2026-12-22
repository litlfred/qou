/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.HermiteLindemann

/-!
# `π` is transcendental

If `π` were algebraic, so would `iπ` be, and `e^{iπ} = -1` would be transcendental by the
Hermite–Lindemann theorem.

Archimedean step: T3 `transcendental_pi`

-- Ref: [lindemann1882]
-/

set_option autoImplicit false

namespace Real

/-- **Lindemann**: `π` is transcendental. -/
theorem transcendental_pi : Transcendental ℚ Real.pi := by
  intro h
  have hI : IsAlgebraic ℚ Complex.I :=
    ⟨Polynomial.X ^ 2 + 1, (Polynomial.monic_X_pow_add_C (1 : ℚ) two_ne_zero).ne_zero, by simp⟩
  have hpi : IsAlgebraic ℚ (Real.pi : ℂ) := h.algebraMap (A := ℂ)
  refine Complex.transcendental_exp (hpi.mul hI)
    (mul_ne_zero (by exact_mod_cast Real.pi_ne_zero) Complex.I_ne_zero) ?_
  rw [Complex.exp_pi_mul_I]
  exact isAlgebraic_one.neg

end Real
