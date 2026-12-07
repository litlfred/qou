import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.StandardModel.QuaternionicElectroweak

/-!
# Trigonometric `U(1)_Y` Companion for `QOU.StandardModel.QuaternionicElectroweak`

Real angle parametrization `u1Y (θ : ℝ)` of the `i`-plane circle subgroup inside `SU(2)`,
split behind `QOU/Transcendental/` (`epic qou-dk7p`).

-- Ref: [leitner2026] rem:tetraplectic-su2-gauge-reading
-/

set_option autoImplicit false

namespace QOU.Tetraplectic

/-- The hypercharge phase `U(1)_Y` at real angle `θ`: a unit quaternion in the `i`-plane. -/
noncomputable def u1Y (θ : ℝ) : Quaternion ℝ := u1YAlg (Real.cos θ) (Real.sin θ)

/-- `U(1)_Y ⊂ SU(2)`: the hypercharge phase is a unit quaternion. -/
theorem u1Y_isSU2 (θ : ℝ) : IsSU2 (u1Y θ) :=
  u1YAlg_isSU2 (Real.cos_sq_add_sin_sq θ)

end QOU.Tetraplectic
