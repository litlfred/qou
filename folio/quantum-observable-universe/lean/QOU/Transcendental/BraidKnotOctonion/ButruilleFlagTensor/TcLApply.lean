import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.SaLApply

/-!
# The invariant tensors of the flag manifold, step 11 of 31: `tcL_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.tcL_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem tcL_apply (u v : E6) : tcL u v = tc (nfP u : ℂ) (nfQ u : ℂ) (toC u) (toC v) := by
  change _ - eeC u 2 * beL u v = _ - _
  rw [mul_comm]; rfl

end QOU.Eightfold.ButruilleNK.Flag
