import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# Entire functions with values in the kernel of the exponential are constant

Archimedean step: T3 `exists_int_of_exp_eq_one`.
-/

namespace QOU.QGeometricLanglands.RankOne

open Complex

/-- If `exp ∘ D = 1` and `D` is entire, then `D` is constant, with value in `2πi ℤ`. -/
theorem exists_int_of_exp_eq_one {D : ℂ → ℂ} (hD : Differentiable ℂ D)
    (h : ∀ w, exp (D w) = 1) : ∃ k : ℤ, ∀ w, D w = k * (2 * Real.pi * I) := by
  have hder : ∀ w, deriv D w = 0 := fun w => by
    have h1 : HasDerivAt (fun w => exp (D w)) (exp (D w) * deriv D w) w :=
      (hD w).hasDerivAt.cexp
    have h2 : (fun w => exp (D w)) = fun _ => 1 := funext h
    rw [h2] at h1
    have := h1.unique (hasDerivAt_const w (1 : ℂ))
    rwa [h w, one_mul] at this
  obtain ⟨k, hk⟩ := exp_eq_one_iff.mp (h 0)
  exact ⟨k, fun w => (is_const_of_deriv_eq_zero hD hder w 0).trans hk⟩

end QOU.QGeometricLanglands.RankOne
