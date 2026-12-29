import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.MemSource

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 11 of 19: `move_eq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.move_eq`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

/-- The action of `g` in complex coordinates. -/
noncomputable def moveC (g : Sp2) (u : E6) : C3 := actZ (lin4 g) (denZ g u)⁻¹ (toC u)

theorem move_eq (g : Sp2) (u : E6) : chartM (g • chartM.symm u) = ofC (moveC g u) :=
  congrArg ofC (coordC_mul_sect (toC u) _ _ g)

end QOU.Eightfold.ButruilleNK.Twistor
