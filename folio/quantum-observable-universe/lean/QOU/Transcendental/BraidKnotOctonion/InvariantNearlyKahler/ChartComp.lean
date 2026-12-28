import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.MetricChart

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 18 of 30: `chart_comp`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.chart_comp`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

theorem chart_comp (x : C.Space) {u : E6} (hu : u ∈ C.φ.target) (v : E6) :
    (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm u) : E6 →L[ℝ] E6)
      (dChartSymm x u v) = v := by
  have : IsManifold 𝓘(ℝ, E6) 1 C.Space := IsManifold.of_le (n := ∞) (by simp)
  exact DFunLike.congr_fun ((mdifferentiable_chart (I := 𝓘(ℝ, E6)) x).comp_symm_deriv
    (by rw [C.chartAt_target]; exact hu)) v

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
