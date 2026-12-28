import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ChartComp

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 19 of 30: `comp_chart`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.comp_chart`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

theorem comp_chart (x : C.Space) {u : E6} (hu : u ∈ C.φ.target) (v : E6) :
    dChartSymm x u ((mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm u) :
      E6 →L[ℝ] E6) v) = v := by
  have : IsManifold 𝓘(ℝ, E6) 1 C.Space := IsManifold.of_le (n := ∞) (by simp)
  have hu' : u ∈ (chartAt E6 x).target := by rw [C.chartAt_target]; exact hu
  have h := (mdifferentiable_chart (I := 𝓘(ℝ, E6)) x).symm_comp_deriv
    ((chartAt E6 x).map_target hu')
  rw [(chartAt E6 x).right_inv hu'] at h
  exact DFunLike.congr_fun h v

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
