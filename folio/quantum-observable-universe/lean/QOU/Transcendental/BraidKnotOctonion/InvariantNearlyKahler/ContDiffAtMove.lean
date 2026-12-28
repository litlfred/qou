import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.IsOpenDomain

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 11 of 30: `contDiffAt_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.contDiffAt_move`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

theorem contDiffAt_move {g : G} {u : E6} (hu : u ∈ C.φ.target) (hg : g • C.φ.symm u ∈ C.φ.source) :
    ContDiffAt ℝ ∞ (C.move g) u :=
  (C.smooth g).contDiffAt ((C.isOpen_domain g).mem_nhds ⟨hu, hg⟩)

end ChartedAction

end QOU.Eightfold.ButruilleNK
