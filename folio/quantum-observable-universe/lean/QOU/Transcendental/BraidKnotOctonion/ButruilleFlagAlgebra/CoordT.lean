import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.Rep
import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor

/-!
# The complex coordinates of the tangent space

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.coordT_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology
open Filter MathlibExt.FlagFrame

/-- The coordinates of the tangent space. -/
noncomputable def coordT : E6 ≃L[ℝ] C3 :=
  ContinuousLinearEquiv.equivOfInverse toCL ofCL ofC_toC toC_ofC

theorem coordT_apply (v : E6) : coordT v = toC v := rfl

end QOU.Eightfold.ButruilleNK.Flag
