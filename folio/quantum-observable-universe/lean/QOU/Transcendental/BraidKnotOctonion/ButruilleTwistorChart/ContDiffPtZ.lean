import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.InvWSq

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 7 of 19: `contDiff_ptZ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.contDiff_ptZ`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

/-- The element of `Sp(2)` over a point of the affine cell. -/
noncomputable def sectM (x : C3) : Sp2 :=
  cellSect x (invZ x) (invW x) (inv_sq (lenZ_pos x)) (invW_sq x)

theorem contDiff_ptZ (i : Fin 4) : ContDiff ℝ ∞ fun u => ptZ (toC u) i := by
  fin_cases i
  · exact contDiff_const
  · exact contDiff_toC 0
  · exact contDiff_toC 1
  · exact contDiff_toC 2

end QOU.Eightfold.ButruilleNK.Twistor
