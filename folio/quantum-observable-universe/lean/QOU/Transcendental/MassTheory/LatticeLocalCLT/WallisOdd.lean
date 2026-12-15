import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# `LatticeLocalCLT`, step 7 of 11: Wallis, odd powers

The overview is in `LatticeLocalCLT.lean`.

The same reduction formula with `W(1) = ∫_{−π}^{π} cos = 0` gives `W(2j+1) = 0`.

Archimedean step: T3 wallis_odd
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Real

/-- **Wallis, odd powers.** `∫_{−π}^{π} cos^{2j+1} = 0`. -/
theorem wallis_odd (j : ℕ) : ∫ k in (-π)..π, cos k ^ (2 * j + 1) = 0 := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [show 2 * (j + 1) + 1 = (2 * j + 1) + 2 by ring, integral_cos_pow, ih]
    simp

end LatticeLocalCLT
end QOU.Archimedean
