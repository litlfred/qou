import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Algebra.BigOperators.Fin
import QOU.Core.FiveTwoSaddleSumRule

/-!
# `FiveTwoSaddleSumRule`, step 1 of 6: `exp_branch_eq_one`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoSaddleSumRule.lean`.

Archimedean step: T1 exp_branch_eq_one
-/

namespace FiveTwo

open Complex

/-! ### Algebraic skeleton (generic commutative ring, §7c)

The saddle cubic, the cube-root parameter, the factorizations and the summed distribution
relations are in `QOU.Core.FiveTwoSaddleSumRule` (same namespace). -/

/-! ### The branch data is a THEOREM, not an assumption

`sum_reflection_of_branch` below takes the branch relation
`2·log yⱼ − 3·log(1−yⱼ) = 2πi·εⱼ` as a hypothesis. It need not be assumed:
it follows from the cubic alone, with no dilogarithm involved. -/

/-- `exp (2·log y − 3·log(1−y)) = 1` whenever `y² = (1−y)³`.

The exponential collapses the logarithms back to `y²/(1−y)³`, which the cubic
makes `1`. No branch choice is made here — that is the point. -/
theorem exp_branch_eq_one {y : ℂ} (hy : y ≠ 0) (hy1 : (1 : ℂ) - y ≠ 0)
    (h : y ^ 2 = (1 - y) ^ 3) :
    Complex.exp (2 * Complex.log y - 3 * Complex.log (1 - y)) = 1 := by
  have e1 : Complex.exp (2 * Complex.log y) = y ^ 2 := by
    rw [show (2 : ℂ) * Complex.log y = Complex.log y + Complex.log y by ring,
      Complex.exp_add, Complex.exp_log hy]
    ring
  have e2 : Complex.exp (3 * Complex.log (1 - y)) = (1 - y) ^ 3 := by
    rw [show (3 : ℂ) * Complex.log (1 - y)
        = Complex.log (1 - y) + Complex.log (1 - y) + Complex.log (1 - y) by ring,
      Complex.exp_add, Complex.exp_add, Complex.exp_log hy1]
    ring
  rw [Complex.exp_sub, e1, e2, h]
  exact div_self (pow_ne_zero 3 hy1)

end FiveTwo
