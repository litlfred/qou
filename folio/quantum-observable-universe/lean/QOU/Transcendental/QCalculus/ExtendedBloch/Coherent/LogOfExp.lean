import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# A logarithm up to sign

Archimedean step: T3 exists_eq_log_add
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

theorem exists_eq_log_add {u z : ℂ} (hz : z ≠ 0) (h : exp (2 * u) = z ^ 2) : ∃ p : ℤ, u = log z + p * (Real.pi * I) := by
  have h1 : exp (2 * u) = exp (2 * log z) := by rw [h, two_mul, exp_add, exp_log hz, sq]
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.1 h1
  exact ⟨n, by linear_combination hn / 2⟩

end ExtendedBloch
