import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ToCCpxE

/-!
# The invariant tensors of the flag manifold, step 21 of 31: `cpx_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.cpx_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

theorem cpx_apply (u v : E6) : toC (cpxE T u v) = (T.p * saL u v) • ff (toC u) +
    (T.q * beL u v) • eeC u + (T.r * tcL u v) • gg := by
  rw [toC_cpxE]
  refine funext3 ?_ ?_ ?_
  · change T.p * saL u v + eeC u 0 * T.q * beL u v =
      T.p * saL u v * 1 + T.q * beL u v * eeC u 0 + T.r * tcL u v * 0
    ring
  · change toC u 2 * T.p * saL u v + eeC u 1 * T.q * beL u v =
      T.p * saL u v * toC u 2 + T.q * beL u v * eeC u 1 + T.r * tcL u v * 0
    ring
  · change eeC u 2 * T.q * beL u v + T.r * tcL u v =
      T.p * saL u v * 0 + T.q * beL u v * eeC u 2 + T.r * tcL u v * 1
    ring

end QOU.Eightfold.ButruilleNK.Flag
