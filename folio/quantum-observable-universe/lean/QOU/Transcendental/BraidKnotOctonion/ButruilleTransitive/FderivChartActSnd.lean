import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.EventuallyChart

/-!
# Step 12 of 31: `fderiv_chartAct_snd`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.fderiv_chartAct_snd`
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

omit [IsManifold 𝓘(ℝ, V) ∞ G] in
/-- The derivative of the action in the direction of `M`. -/
theorem fderiv_chartAct_snd {x : M} {p : V × E6} (h1 : p.2 ∈ (chartAt E6 x).target)
    (h2 : (unitChart p.1 : G) • (chartAt E6 x).symm p.2 ∈ (chartAt E6 x).source)
    (h3 : DifferentiableAt ℝ (chartAct (V := V) G x) p)
    (h4 : ContMDiff 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ fun y : M => (unitChart p.1 : G) • y) (v : E6) :
    fderiv ℝ (chartAct (V := V) G x) p (0, v) =
      (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x)
        ((unitChart p.1 : G) • (chartAt E6 x).symm p.2) : E6 →L[ℝ] E6)
      ((mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (fun y : M => (unitChart p.1 : G) • y)
        ((chartAt E6 x).symm p.2) : E6 →L[ℝ] E6) (dChartSymm x p.2 v)) := by
  have a0 : HasFDerivAt (fun u : E6 => ((p.1, u) : V × E6)) (ContinuousLinearMap.inr ℝ V E6) p.2 :=
    (hasFDerivAt_const p.1 p.2).prodMk (hasFDerivAt_id p.2)
  have a1 := HasFDerivAt.comp p.2 (g := chartAct (V := V) G x) h3.hasFDerivAt a0
  have b1 := ((mdiff_chart x).mdifferentiableAt_symm h1).hasMFDerivAt
  have b2 := ((h4.contMDiffAt (x := (chartAt E6 x).symm p.2)).mdifferentiableAt
    (by simp)).hasMFDerivAt
  have b3 := ((mdiff_chart x).mdifferentiableAt h2).hasMFDerivAt
  have b4 := (HasMFDerivAt.comp p.2 b3 (HasMFDerivAt.comp p.2 b2 b1)).hasFDerivAt
  exact DFunLike.congr_fun (a1.unique b4) v

end QOU.Eightfold.ButruilleNK
