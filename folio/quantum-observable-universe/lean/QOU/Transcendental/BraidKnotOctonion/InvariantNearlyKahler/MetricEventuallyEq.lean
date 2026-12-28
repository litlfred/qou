import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.HasFDerivAtCoframe

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 24 of 30: `metric_eventuallyEq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.metric_eventuallyEq`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

theorem metric_eventuallyEq (x : C.Space) (v w : E6) :
    chartMetric (fun _ : C.Space => D.g₀) x v w =ᶠ[𝓝 0] fun u => D.g₀ (D.Θ u v) (D.Θ u w) :=
  eventually_of_mem target_mem fun _ hu => D.metric_chart x hu v w

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
