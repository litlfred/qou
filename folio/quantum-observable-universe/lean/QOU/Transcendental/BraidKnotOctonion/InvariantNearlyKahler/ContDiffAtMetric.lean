import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.EndoEventuallyEq

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 26 of 30: `contDiffAt_metric`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.contDiffAt_metric`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

theorem contDiffAt_metric (v w : E6) :
    ContDiffAt ℝ ∞ (fun u => D.g₀ (D.Θ u v) (D.Θ u w)) 0 :=
  (D.g₀.contDiff.contDiffAt.comp 0 (D.Θ_smooth.clm_apply contDiffAt_const)).clm_apply
    (D.Θ_smooth.clm_apply contDiffAt_const)

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
