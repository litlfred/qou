import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev.Basic
import Mathlib.NumberTheory.Niven
import Mathlib.Data.Nat.Factorial.BigOperators
import QOU.Core.HornAlgebraicRepack
import QOU.Core.SlotCoeffBounds
import QOU.Core.HornRepackAlgebra

/-!
# `HornRepackReal`, step 1 of 4: `prod_two_sin_eq`

Split from `QOU.Transcendental.MassTheory.HornRepackReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HornRepackReal.lean`.

Archimedean step: T1 prod_two_sin_eq
-/

set_option autoImplicit false
namespace QOU.Transcendental.HornRepackReal

open Real Finset Polynomial Polynomial.Chebyshev

/-- **Algebraic horn, circle reading.** `∏_{j=1}^{k} 2 sin(jh) = (2 sin h)ᵏ ∏_{j=1}^{k} S_{j−1}(2 cos h)`. -/
theorem prod_two_sin_eq (h : ℝ) (k : ℕ) :
    ∏ i ∈ range k, (2 * Real.sin ((i + 1 : ℕ) * h)) =
      (2 * Real.sin h) ^ k * ∏ i ∈ range k, (S ℝ (i : ℤ)).eval (2 * Real.cos h) := by
  have hc : (2 * Real.sin h) ^ k = ∏ _i ∈ range k, (2 * Real.sin h) := by simp
  rw [hc, ← prod_mul_distrib]
  refine prod_congr rfl fun i _ => ?_
  have := S_two_mul_real_cos h (i : ℤ)
  push_cast at this ⊢
  rw [← this]
  ring

end QOU.Transcendental.HornRepackReal
