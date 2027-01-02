import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.BeLApply

/-!
# The invariant tensors of the flag manifold, step 10 of 31: `saL_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.saL_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem saL_apply (u v : E6) : saL u v = sa (nfP u : ℂ) (nfQ u : ℂ) (toC u) (toC v) := by
  change _ - eeC u 0 * beL u v = _ - _
  rw [mul_comm]; rfl

end QOU.Eightfold.ButruilleNK.Flag
