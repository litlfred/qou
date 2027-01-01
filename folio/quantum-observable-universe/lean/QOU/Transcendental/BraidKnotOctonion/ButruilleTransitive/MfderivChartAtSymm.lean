import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.MdiffChart

/-!
# Step 3 of 31: `mfderiv_chartAt_symm`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.mfderiv_chartAt_symm`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {N : Type*} [TopologicalSpace N]
  [ChartedSpace E N]

variable [IsManifold 𝓘(ℝ, E) ∞ N]

/-- The differential of the inverse chart is the identity at the image of `x`. -/
theorem mfderiv_chartAt_symm (x : N) :
    (mfderiv 𝓘(ℝ, E) 𝓘(ℝ, E) (chartAt E x).symm (chartAt E x x) : E →L[ℝ] E) =
      ContinuousLinearMap.id ℝ E := by
  have h := (mdiff_chart x).symm_comp_deriv (mem_chart_source E x)
  rw [(hasMFDerivAt_chartAt x).mfderiv] at h
  exact h

end QOU.Eightfold.ButruilleNK
