import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.HasMFDerivAtUnitChart

/-!
# Step 7 of 31: `contMDiffAt_mul_unitChart`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.contMDiffAt_mul_unitChart`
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
theorem contMDiffAt_mul_unitChart : ContMDiffAt 𝓘(ℝ, V × V) 𝓘(ℝ, V) ∞
    (fun p : V × V => (unitChart p.1 * unitChart p.2 : G)) (0, 0) := by
  have h1 : ContMDiffAt 𝓘(ℝ, V × V) 𝓘(ℝ, V) ∞ (fun p : V × V => (unitChart p.1 : G)) (0, 0) :=
    ContMDiffAt.comp (I' := 𝓘(ℝ, V)) (0, 0) (g := (unitChart : V → G)) contMDiffAt_unitChart
      contDiffAt_fst.contMDiffAt
  have h2 : ContMDiffAt 𝓘(ℝ, V × V) 𝓘(ℝ, V) ∞ (fun p : V × V => (unitChart p.2 : G)) (0, 0) :=
    ContMDiffAt.comp (I' := 𝓘(ℝ, V)) (0, 0) (g := (unitChart : V → G)) contMDiffAt_unitChart
      contDiffAt_snd.contMDiffAt
  exact ContMDiffAt.comp (I' := 𝓘(ℝ, V).prod 𝓘(ℝ, V)) (0, 0) (g := fun p : G × G => p.1 * p.2)
    hmul.contMDiffAt (h1.prodMk h2)

end QOU.Eightfold.ButruilleNK
