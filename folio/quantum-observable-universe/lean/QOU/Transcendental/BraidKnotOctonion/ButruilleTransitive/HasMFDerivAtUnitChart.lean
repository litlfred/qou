import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ContMDiffAtUnitChart

/-!
# Step 6 of 31: `hasMFDerivAt_unitChart`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.hasMFDerivAt_unitChart`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G]
  {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]

variable [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M]

theorem hasMFDerivAt_unitChart : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, V) (unitChart : V → G) 0
    (ContinuousLinearMap.id ℝ V) := by
  have h1 : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, V) (fun a : V => chartAt V (1 : G) 1 + a) 0
      (ContinuousLinearMap.id ℝ V) :=
    ((hasFDerivAt_id (0 : V)).const_add _).hasMFDerivAt
  have h2 : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, V) (chartAt V (1 : G)).symm (chartAt V (1 : G) 1 + 0)
      (ContinuousLinearMap.id ℝ V) := by
    rw [add_zero, ← mfderiv_chartAt_symm (1 : G)]
    exact ((mdiff_chart (1 : G)).mdifferentiableAt_symm (mem_chart_target V 1)).hasMFDerivAt
  exact HasMFDerivAt.comp (0 : V) h2 h1

end QOU.Eightfold.ButruilleNK
