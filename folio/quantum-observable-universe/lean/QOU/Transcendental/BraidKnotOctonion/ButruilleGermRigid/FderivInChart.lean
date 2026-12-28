import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.HomothetyInChart

/-!
# The derivative in charts at the centre

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.fderiv_in_chart`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
  [ChartedSpace E6 M]

/-- The derivative in charts at the centre of the chart. -/
theorem fderiv_in_chart [IsManifold 𝓘(ℝ, E6) ∞ N] [IsManifold 𝓘(ℝ, E6) ∞ M] {f : N → M} {y : N}
    {x : M} (hf : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ f y) (hx : f y ∈ (chartAt E6 x).source) :
    fderiv ℝ (chartAt E6 x ∘ f ∘ (chartAt E6 y).symm) (chartAt E6 y y) =
      (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) (f y) : E6 →L[ℝ] E6).comp
        ((mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f y : E6 →L[ℝ] E6).comp
          (dChartSymm y (chartAt E6 y y))) := by
  have hyy : (chartAt E6 y).symm (chartAt E6 y y) = y :=
    (chartAt E6 y).left_inv (mem_chart_source E6 y)
  have d1 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 y).symm (chartAt E6 y y)
      (dChartSymm y (chartAt E6 y y)) :=
    ((mdiff_chart y).mdifferentiableAt_symm (mem_chart_target E6 y)).hasMFDerivAt
  have d2 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) f ((chartAt E6 y).symm (chartAt E6 y y))
      (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f y : E6 →L[ℝ] E6) := by
    rw [hyy]; exact (hf.mdifferentiableAt (by simp)).hasMFDerivAt
  have d3 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x)
      ((f ∘ (chartAt E6 y).symm) (chartAt E6 y y))
      (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) (f y) : E6 →L[ℝ] E6) := by
    rw [Function.comp_apply, hyy]; exact ((mdiff_chart x).mdifferentiableAt hx).hasMFDerivAt
  exact (hasMFDerivAt_iff_hasFDerivAt.mp (d3.comp _ (d2.comp _ d1))).fderiv

end QOU.Eightfold.ButruilleNK
