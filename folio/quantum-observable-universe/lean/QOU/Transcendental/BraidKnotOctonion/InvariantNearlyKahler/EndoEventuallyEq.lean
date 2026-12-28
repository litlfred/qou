import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.MetricEventuallyEq

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 25 of 30: `endo_eventuallyEq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.endo_eventuallyEq`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

theorem endo_eventuallyEq (x : C.Space) (v : E6) :
    chartEndo (fun _ : C.Space => D.J₀) x v =ᶠ[𝓝 0]
      fun u => (D.Θ u).inverse (D.J₀ (D.Θ u v)) :=
  eventually_of_mem target_mem fun _ hu => D.endo_chart x hu v

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
