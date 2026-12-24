import QOU.Transcendental.MassTheory.HornRepackReal.ProdTwoSinEq

/-!
# `HornRepackReal`, step 2 of 4: `prod_two_sinh_eq`

Split from `QOU.Transcendental.MassTheory.HornRepackReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HornRepackReal.lean`.

Archimedean step: T1 prod_two_sinh_eq
-/

set_option autoImplicit false
namespace QOU.Transcendental.HornRepackReal

open Real Finset Polynomial Polynomial.Chebyshev

/-- **Algebraic horn, hyperbolic reading.**
`∏_{j=1}^{k} 2 sinh(js) = (2 sinh s)ᵏ ∏_{j=1}^{k} S_{j−1}(2 cosh s)`. -/
theorem prod_two_sinh_eq (s : ℝ) (k : ℕ) :
    ∏ i ∈ range k, (2 * Real.sinh ((i + 1 : ℕ) * s)) =
      (2 * Real.sinh s) ^ k * ∏ i ∈ range k, (S ℝ (i : ℤ)).eval (2 * Real.cosh s) := by
  have hc : (2 * Real.sinh s) ^ k = ∏ _i ∈ range k, (2 * Real.sinh s) := by simp
  rw [hc, ← prod_mul_distrib]
  refine prod_congr rfl fun i _ => ?_
  have := S_two_mul_real_cosh s (i : ℤ)
  push_cast at this ⊢
  rw [← this]
  ring

end QOU.Transcendental.HornRepackReal
