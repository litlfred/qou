import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6.DotESymm

/-!
# The invariant structure of `S⁶` is unique, step 4 of 9: `dotE_J₀`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.dotE_J₀`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped Manifold ContDiff Topology

open MathlibExt.CrossSeven

theorem dotE_J₀ (v w : E6) : dotE (J₀ v) w = -dotE v (J₀ w) := by
  rw [dt_apply, dt_apply, ins_J₀, ins_J₀, form7_swap, dotProduct_comm]

end QOU.Eightfold.ButruilleNK.S6
