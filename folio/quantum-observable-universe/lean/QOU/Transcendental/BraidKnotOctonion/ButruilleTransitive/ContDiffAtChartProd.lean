import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ContMDiffAtMulUnitChart

/-!
# Step 8 of 31: `contDiffAt_chartProd`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.contDiffAt_chartProd`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G]
  {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]

variable [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M]

variable (hmul : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, V)) 𝓘(ℝ, V) ∞ fun p : G × G => p.1 * p.2)
  (hact : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, E6)) 𝓘(ℝ, E6) ∞ fun p : G × M => p.1 • p.2)

include hmul in
theorem contDiffAt_chartProd : ContDiffAt ℝ ∞ (chartProd (V := V) G) (0, 0) := by
  have h4 : ContMDiffAt 𝓘(ℝ, V) 𝓘(ℝ, V) ∞ (chartAt V (1 : G))
      (unitChart (0 : V) * unitChart (0 : V)) := by
    rw [unitChart_zero, one_mul]
    exact contMDiffOn_chart.contMDiffAt
      ((chartAt V (1 : G)).open_source.mem_nhds (mem_chart_source V 1))
  exact (ContMDiffAt.comp (0, 0) h4 (contMDiffAt_mul_unitChart hmul)).contDiffAt.sub
    contDiffAt_const

end QOU.Eightfold.ButruilleNK
