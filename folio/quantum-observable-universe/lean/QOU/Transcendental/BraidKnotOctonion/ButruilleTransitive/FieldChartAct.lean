import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.FderivChartActSnd

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 13 of 31: `field_chartAct`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.field_chartAct`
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

include hact in
/-- The vector field of `a` in the chart. -/
theorem field_chartAct {x : M} {u : E6} (h1 : u ∈ (chartAt E6 x).target)
    (h3 : DifferentiableAt ℝ (chartAct (V := V) G x) (0, u)) (a : V) :
    field (chartAct G x) a u = (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x)
      ((chartAt E6 x).symm u) : E6 →L[ℝ] E6) (actionField G ((chartAt E6 x).symm u) a) := by
  set y := (chartAt E6 x).symm u with hy
  have hys : y ∈ (chartAt E6 x).source := (chartAt E6 x).map_target h1
  have a0 : HasFDerivAt (fun a : V => ((a, u) : V × E6)) (ContinuousLinearMap.inl ℝ V E6) 0 :=
    (hasFDerivAt_id (0 : V)).prodMk (hasFDerivAt_const u 0)
  have a1 := HasFDerivAt.comp (0 : V) (g := chartAct (V := V) G x) h3.hasFDerivAt a0
  have horb : ContMDiff 𝓘(ℝ, V) 𝓘(ℝ, E6) ∞ fun g : G => g • y :=
    hact.comp (contMDiff_id.prodMk contMDiff_const)
  have b2 : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, E6) (fun g : G => g • y) (unitChart (0 : V))
      (actionField G y : V →L[ℝ] E6) := by
    rw [unitChart_zero]
    exact ((horb.contMDiffAt (x := 1)).mdifferentiableAt (by simp)).hasMFDerivAt
  have b3 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((unitChart (0 : V) : G) • y)
      (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) y : E6 →L[ℝ] E6) := by
    rw [unitChart_zero, one_smul]
    exact ((mdiff_chart x).mdifferentiableAt hys).hasMFDerivAt
  have b4 := (HasMFDerivAt.comp (0 : V) b3
    (HasMFDerivAt.comp (0 : V) b2 hasMFDerivAt_unitChart)).hasFDerivAt
  exact DFunLike.congr_fun (a1.unique b4) a

end QOU.Eightfold.ButruilleNK
