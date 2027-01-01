import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffEeC

/-!
# The invariant tensors of the flag manifold, step 9 of 31: `beL_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.beL_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

/-- The coordinate orthogonal to the two fibres. -/
noncomputable def beL (u : E6) : E6 →L[ℝ] ℂ := prC 2 3 - toC u 2 • prC 0 1

/-- The coordinate along the first fibre. -/
noncomputable def saL (u : E6) : E6 →L[ℝ] ℂ := prC 0 1 - eeC u 0 • beL u

/-- The coordinate along the second fibre. -/
noncomputable def tcL (u : E6) : E6 →L[ℝ] ℂ := prC 4 5 - eeC u 2 • beL u

theorem beL_apply (u v : E6) : beL u v = be (toC u) (toC v) := rfl

end QOU.Eightfold.ButruilleNK.Flag
