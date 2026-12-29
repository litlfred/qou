import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ContDiffAtClmOfApply

/-!
# Step 5 of 31: `contMDiffAt_unitChart`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.contMDiffAt_unitChart`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G]
  {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]

variable [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M]

/-- The vector field on `M` of a tangent vector `a` of `G` at `1`. -/
noncomputable def actionField (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G]
    [MulAction G M] (y : M) : V →L[ℝ] E6 :=
  mfderiv 𝓘(ℝ, V) 𝓘(ℝ, E6) (fun g : G => g • y) 1

theorem contMDiffAt_unitChart : ContMDiffAt 𝓘(ℝ, V) 𝓘(ℝ, V) ∞ (unitChart : V → G) 0 := by
  have h1 : ContMDiffAt 𝓘(ℝ, V) 𝓘(ℝ, V) ∞ (fun a : V => chartAt V (1 : G) 1 + a) 0 :=
    (contDiffAt_const.add contDiffAt_id).contMDiffAt
  have h2 : ContMDiffAt 𝓘(ℝ, V) 𝓘(ℝ, V) ∞ (chartAt V (1 : G)).symm (chartAt V (1 : G) 1 + 0) := by
    rw [add_zero]
    exact contMDiffOn_chart_symm.contMDiffAt
      ((chartAt V (1 : G)).open_target.mem_nhds (mem_chart_target V 1))
  exact h2.comp 0 h1

end QOU.Eightfold.ButruilleNK
