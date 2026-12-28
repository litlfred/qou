import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6.DotEJ₀

/-!
# The invariant structure of `S⁶` is unique, step 5 of 9: `dotE_pos`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.dotE_pos`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped Manifold ContDiff Topology

open MathlibExt.CrossSeven

theorem dotE_pos {v : E6} (hv : v ≠ 0) : 0 < dotE v v :=
  dot7_self_pos fun h => hv (by rw [← tl_ins v, h, map_zero])

end QOU.Eightfold.ButruilleNK.S6
