import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra.Rep
import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart

/-!
# The complex coordinates of the tangent space

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.coordT_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology
open Filter MathlibExt.TwistorFrame
open MathlibExt.FlagFrame (funext3)
open Flag (C3 ofC toC ofCL toCL toC_ofC ofC_toC toC_zero)

/-- The coordinates of the tangent space. -/
noncomputable def coordT : E6 ≃L[ℝ] C3 :=
  ContinuousLinearEquiv.equivOfInverse toCL ofCL ofC_toC toC_ofC

theorem coordT_apply (v : E6) : coordT v = toC v := rfl

end QOU.Eightfold.ButruilleNK.Twistor
