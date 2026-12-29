import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.HasMFDerivAtChartAt

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 2 of 31: `mdiff_chart`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.mdiff_chart`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {N : Type*} [TopologicalSpace N]
  [ChartedSpace E N]

variable [IsManifold 𝓘(ℝ, E) ∞ N]

theorem mdiff_chart (x : N) : (chartAt E x).MDifferentiable 𝓘(ℝ, E) 𝓘(ℝ, E) := by
  have : IsManifold 𝓘(ℝ, E) 1 N := IsManifold.of_le (n := ∞) (by simp)
  exact mdifferentiable_chart x

end QOU.Eightfold.ButruilleNK
