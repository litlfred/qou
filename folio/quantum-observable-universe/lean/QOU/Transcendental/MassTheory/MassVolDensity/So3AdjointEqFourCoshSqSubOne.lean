import QOU.Transcendental.MassTheory.MassVolDensity.Su2FundamentalEqTwoCosh

/-!
# `MassVolDensity`, step 11 of 13: `so3_adjoint_eq_four_cosh_sq_sub_one`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T1 so3_adjoint_eq_four_cosh_sq_sub_one
-/

namespace QOU.Mass

/-- SO(3)_q adjoint (vector, j=1) Weyl character `χ_1(η) = sinh(3η)/sinh η`
    (the `[3]_q` quantum integer at `q = e^η`). The lowest integer-spin
    irrep, i.e. the lowest one descending through SO(3) = SU(2)/ℤ₂. -/
noncomputable def so3_adjoint_character (η : ℝ) : ℝ :=
  Real.sinh (3 * η) / Real.sinh η

/-- Closed form `[3]_q = 4 cosh²η − 1` (for `sinh η ≠ 0`), via
    `sinh(3η) = sinh η · (4 sinh²η + 3)` and `sinh²η = cosh²η − 1`. -/
theorem so3_adjoint_eq_four_cosh_sq_sub_one (η : ℝ) (hη : Real.sinh η ≠ 0) :
    so3_adjoint_character η = 4 * Real.cosh η ^ 2 - 1 := by
  unfold so3_adjoint_character
  have hnum : Real.sinh (3 * η) = Real.sinh η * (4 * Real.sinh η ^ 2 + 3) := by
    rw [Real.sinh_three_mul]; ring
  rw [hnum, mul_comm, mul_div_assoc, div_self hη, mul_one, Real.sinh_sq]
  ring

end QOU.Mass
