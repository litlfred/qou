import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6.BilinStabiliser

/-!
# The invariant structure of `S⁶` is unique, step 3 of 9: `dotE_symm`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.dotE_symm`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped Manifold ContDiff Topology

open MathlibExt.CrossSeven

theorem dotE_symm (v w : E6) : dotE v w = dotE w v := by
  rw [dt_apply, dt_apply, dotProduct_comm]

end QOU.Eightfold.ButruilleNK.S6
