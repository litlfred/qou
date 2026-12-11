import QOU.Transcendental.MassTheory.HornRepackReal.ProdTwoSinhEq

/-!
# `HornRepackReal`, step 3 of 4: `isIntegral_volume_factor`

Split from `QOU.Transcendental.MassTheory.HornRepackReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HornRepackReal.lean`.

Archimedean step: T1 isIntegral_volume_factor
-/

set_option autoImplicit false
namespace QOU.Transcendental.HornRepackReal

open Real Finset Polynomial Polynomial.Chebyshev

/-- **The volume is packed by algebraic integers.** At `h = rπ`, `r ∈ ℚ`, every volume factor
`S_{j−1}(2 cos h) = sin(jh)/sin h` is an algebraic integer. -/
theorem isIntegral_volume_factor (r : ℚ) (n : ℤ) :
    IsIntegral ℤ ((S ℝ n).eval (2 * Real.cos (r * π))) :=
  isIntegral_S_eval (isIntegral_two_mul_cos_rat_mul_pi r) n

end QOU.Transcendental.HornRepackReal
