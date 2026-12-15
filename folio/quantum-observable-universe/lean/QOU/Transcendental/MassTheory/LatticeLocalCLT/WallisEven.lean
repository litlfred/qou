import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# `LatticeLocalCLT`, step 6 of 11: Wallis, even powers

The overview is in `LatticeLocalCLT.lean`.

Mathlib's reduction formula `integral_cos_pow` on `[−π, π]`, where the boundary terms vanish
(`sin(±π) = 0`), gives `W(2j+2) = (2j+1)/(2j+2) · W(2j)` with `W(0) = 2π`; induction gives
the closed form.

Archimedean step: T3 wallis_even
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Real
open scoped Nat

/-- **Wallis, even powers.** `∫_{−π}^{π} cos^{2j} = 2π (2j)! / (4ʲ (j!)²)`. -/
theorem wallis_even (j : ℕ) :
    ∫ k in (-π)..π, cos k ^ (2 * j) = 2 * π * ((2 * j)! : ℝ) / (4 ^ j * (j ! : ℝ) ^ 2) := by
  induction j with
  | zero => simp; ring
  | succ j ih =>
    rw [show 2 * (j + 1) = 2 * j + 2 by ring, integral_cos_pow, ih]
    simp only [sin_pi, sin_neg, mul_zero]
    rw [show 2 * j + 2 = (2 * j + 1) + 1 by ring, Nat.factorial_succ, Nat.factorial_succ,
      Nat.factorial_succ]
    push_cast
    field_simp
    ring

end LatticeLocalCLT
end QOU.Archimedean
