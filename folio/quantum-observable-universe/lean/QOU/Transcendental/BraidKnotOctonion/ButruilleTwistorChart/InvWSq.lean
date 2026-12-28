import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.ContinuousOnCoordM

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 6 of 19: `invW_sq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.invW_sq`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

/-- The inverse of the length of `Z`. -/
noncomputable def invZ (x : C3) : ℝ := (√(lenZ x))⁻¹

/-- The factor of the second column. -/
noncomputable def invW (x : C3) : ℝ := (√(lenA x))⁻¹ * invZ x

theorem invW_sq (x : C3) : invW x * invW x * lenA x = invZ x * invZ x := by
  rw [invW]
  linear_combination invZ x * invZ x * inv_sq (lenA_pos x)

end QOU.Eightfold.ButruilleNK.Twistor
