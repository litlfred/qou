import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ChartAtSymmApply

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 6 of 30: `chartAt_target`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.chartAt_target`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

theorem chartAt_target (x : C.Space) : (chartAt E6 x).target = C.φ.target := by
  change (C.chart _).target = _
  simp only [chart]
  first
    | rfl
    | (simp [Homeomorph.transOpenPartialHomeomorph_eq_trans]; done)
    | (ext; simp [Homeomorph.transOpenPartialHomeomorph, Equiv.transPartialEquiv])

end ChartedAction

end QOU.Eightfold.ButruilleNK
