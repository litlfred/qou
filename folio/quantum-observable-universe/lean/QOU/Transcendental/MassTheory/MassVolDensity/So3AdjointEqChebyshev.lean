import QOU.Transcendental.MassTheory.MassVolDensity.So3AdjointEqFourCoshSqSubOne

/-!
# `MassVolDensity`, step 12 of 13: `so3_adjoint_eq_chebyshev`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T1 so3_adjoint_eq_chebyshev
-/

namespace QOU.Mass

/-- **The SO(3)_q adjoint is the Chebyshev square of the SU(2)_q doublet:
    `[3]_q = [2]_q² − 1`.** This is the ℤ₂-quotient level structure —
    the j=1 (integer-spin) character is the symmetric-square-minus-trivial
    of the j=½ doublet, the lowest irrep surviving SO(3) = SU(2)/ℤ₂. -/
theorem so3_adjoint_eq_chebyshev (η : ℝ) (hη : Real.sinh η ≠ 0) :
    so3_adjoint_character η = su2_fundamental_character η ^ 2 - 1 := by
  rw [so3_adjoint_eq_four_cosh_sq_sub_one η hη, su2_fundamental_eq_two_cosh η hη]
  ring

end QOU.Mass
