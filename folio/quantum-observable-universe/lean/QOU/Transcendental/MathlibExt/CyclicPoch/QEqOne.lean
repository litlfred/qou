import QOU.Transcendental.MathlibExt.CyclicPoch.Defs

/-!
# `qᵘ = 1` only at the multiples of `N`

Archimedean step: T3 Q_eq_one_iff
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex

/-- `exp (2πi u/N) = 1` exactly when `u` is a multiple of `N`. -/
theorem Q_eq_one_iff {N : ℕ} (hN : N ≠ 0) (u : ℂ) : cexp (2 * Real.pi * I / N * u) = 1 ↔ ∃ n : ℤ, u = n * N := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have h2 := two_pi_I_ne_zero
  rw [exp_eq_one_iff]
  refine exists_congr fun n => ⟨fun h => ?_, fun h => ?_⟩
  · have : 2 * Real.pi * I * (u / N) = 2 * Real.pi * I * n := by linear_combination h
    have := mul_left_cancel₀ h2 this
    rw [div_eq_iff hN'] at this; exact this
  · rw [h, div_mul_eq_mul_div, mul_comm (n : ℂ) N, ← mul_assoc, mul_right_comm, mul_div_assoc, div_self hN']; ring

end QOU.MathlibExt.CyclicPoch
