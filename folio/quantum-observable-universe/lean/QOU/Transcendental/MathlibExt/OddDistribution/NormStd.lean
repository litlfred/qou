import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar

/-!
# Values of the standard additive character

Step of the evaluation of `L(1, χ)` for odd `χ`, `GaussSumMulLFunctionEqBernoulli`.

Archimedean step: T3 norm_std
-/

set_option autoImplicit false
open Complex

namespace OddDistribution
variable {f : ℕ} [NeZero f]

/-- The standard additive character has absolute value `1`. -/
theorem norm_std (j : ZMod f) : ‖ZMod.stdAddChar j‖ = 1 := by
  rw [ZMod.stdAddChar_apply]; exact Circle.norm_coe _

end OddDistribution
