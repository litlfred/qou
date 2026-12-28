import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ExistsDChartSymm

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 17 of 30: `metric_chart`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.metric_chart`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

/-- The metric in the chart at `x`. -/
theorem metric_chart (x : C.Space) {u : E6} (hu : u ∈ C.φ.target) (v w : E6) :
    D.g₀ (dChartSymm x u v) (dChartSymm x u w) = D.g₀ (D.Θ u v) (D.Θ u w) := by
  obtain ⟨h, h0, h1⟩ := D.exists_dChartSymm x hu
  rw [h1]
  exact D.g_inv h h0 _ _

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
