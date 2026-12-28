import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# The kernel of the exponential on the diagonal line

For `H = diag(1, -1)`, written as the function `![1, -1]`, the elements `exp ((2πi c) H)` and
`exp ((2πi c') H)` agree exactly when `c - c'` is an integer.

Archimedean step: T3 exp_cartan_eq_iff

## References
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Complex

namespace QOU.Transcendental.BringsSurface

/-- Two residue sums give the same diagonal element exactly when they differ by an integer. -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem exp_cartan_eq_iff (c c' : ℂ) :
    NormedSpace.exp ℂ ((2 * Real.pi * I * c) • ![(1 : ℂ), -1]) =
        NormedSpace.exp ℂ ((2 * Real.pi * I * c') • ![(1 : ℂ), -1]) ↔ ∃ m : ℤ, c = c' + m := by
  have key : ∀ x : ℂ, NormedSpace.exp ℂ ((2 * Real.pi * I * x) • ![(1 : ℂ), -1]) =
      ![Complex.exp (2 * Real.pi * I * x), Complex.exp (-(2 * Real.pi * I * x))] := fun x => by
    ext i
    rw [Pi.coe_exp ℂ, ← Complex.exp_eq_exp_ℂ]
    fin_cases i <;> simp
  have h2 : (2 * Real.pi * I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
  rw [key, key]
  constructor
  · intro h
    obtain ⟨m, hm⟩ := Complex.exp_eq_exp_iff_exists_int.mp (by simpa using congrFun h 0)
    exact ⟨m, mul_left_cancel₀ h2 (by rw [hm]; ring)⟩
  · rintro ⟨m, rfl⟩
    have h1 : Complex.exp (2 * Real.pi * I * (c' + m)) = Complex.exp (2 * Real.pi * I * c') :=
      Complex.exp_eq_exp_iff_exists_int.mpr ⟨m, by ring⟩
    rw [Complex.exp_neg, Complex.exp_neg, h1]

end QOU.Transcendental.BringsSurface
