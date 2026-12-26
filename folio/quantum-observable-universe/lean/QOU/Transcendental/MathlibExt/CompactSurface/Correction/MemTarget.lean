import QOU.Transcendental.MathlibExt.CompactSurface.Correction.DzbarTransition

/-!
# Solving `∂̄ u = Ω` up to an integral operator: `mem_target`

One step towards `exists_dbar`; see `Correction.lean`.

Archimedean step: T3 mem_target
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type*} [Fintype ι]

namespace DiscCover

variable (C : DiscCover X ι)

theorem mem_target (i : ι) {w : ℂ} (hw : ‖w‖ ≤ 4) : w ∈ (C.e i).target :=
  C.ball i (mem_closedBall_zero_iff.2 hw)

end DiscCover

end CompactSurface
