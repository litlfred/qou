import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ContDiffAtChartProd

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 9 of 31: `contMDiffAt_moved`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.contMDiffAt_moved`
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

/-- The moved point `h • φ⁻¹ u`. -/
theorem contMDiffAt_moved (hact : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, E6)) 𝓘(ℝ, E6) ∞
    fun p : G × M => p.1 • p.2) (x : M) :
    ContMDiffAt 𝓘(ℝ, V × E6) 𝓘(ℝ, E6) ∞
      (fun p : V × E6 => (unitChart p.1 : G) • (chartAt E6 x).symm p.2) (0, chartAt E6 x x) := by
  have h1 : ContMDiffAt 𝓘(ℝ, V × E6) 𝓘(ℝ, V) ∞ (fun p : V × E6 => (unitChart p.1 : G))
      (0, chartAt E6 x x) :=
    ContMDiffAt.comp (I' := 𝓘(ℝ, V)) (0, chartAt E6 x x) (g := (unitChart : V → G))
      contMDiffAt_unitChart contDiffAt_fst.contMDiffAt
  have h2 : ContMDiffAt 𝓘(ℝ, V × E6) 𝓘(ℝ, E6) ∞ (fun p : V × E6 => (chartAt E6 x).symm p.2)
      (0, chartAt E6 x x) :=
    ContMDiffAt.comp (0, chartAt E6 x x) (contMDiffOn_chart_symm.contMDiffAt
      ((chartAt E6 x).open_target.mem_nhds (mem_chart_target E6 x))) contDiffAt_snd.contMDiffAt
  exact ContMDiffAt.comp (I' := 𝓘(ℝ, V).prod 𝓘(ℝ, E6)) (0, chartAt E6 x x)
    (g := fun p : G × M => p.1 • p.2) hact.contMDiffAt (h1.prodMk h2)

end QOU.Eightfold.ButruilleNK
