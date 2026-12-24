import Mathlib.Tactic

/-!
# The Nachtmann weight `(1 + 2r)/(1 + r)²`

Moved out of `QOU.StandardModel.NeutronInnerGammaWBox` by the per-theorem strangler (names
and namespace unchanged): a rational function of `r`, no limit or integral.
-/

set_option autoImplicit false

namespace QOU.StandardModel.NeutronInnerGammaWBox

/-- The Nachtmann weight `(1 + 2r)/(1 + r)²`. -/
noncomputable def nachtmannWeight (r : ℝ) : ℝ := (1 + 2 * r) / (1 + r) ^ 2

/-- At `r = 1` (Bjorken limit) the weight is `3/4`. -/
theorem nachtmannWeight_one : nachtmannWeight 1 = 3 / 4 := by
  norm_num [nachtmannWeight]

end QOU.StandardModel.NeutronInnerGammaWBox
