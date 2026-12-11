import QOU.Transcendental.MassTheory.MassVolDensity.BindingDifferenceOdd

/-!
# `MassVolDensity`, step 10 of 13: `su2_fundamental_eq_two_cosh`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T1 su2_fundamental_eq_two_cosh
-/

namespace QOU.Mass

/-- SU(2)_q fundamental Weyl character `χ_{1/2}(η) = sinh(2η)/sinh η`
    (the j=½ doublet; `[2]_q` at `q = e^η`). -/
noncomputable def su2_fundamental_character (η : ℝ) : ℝ :=
  Real.sinh (2 * η) / Real.sinh η

/-- **The fundamental SU(2)_q character is the U(1) doublet `2 cosh η`.**
    This is the bridge: the abelian cosh is the j=½ SU(2) character, so the
    recurring `[2]_q ≈ 2.0109` weight is simultaneously the doublet
    SU(2) character and `2 cosh(log q₀)`. -/
theorem su2_fundamental_eq_two_cosh (η : ℝ) (hη : Real.sinh η ≠ 0) :
    su2_fundamental_character η = 2 * Real.cosh η := by
  unfold su2_fundamental_character
  rw [Real.sinh_two_mul]
  field_simp

end QOU.Mass
