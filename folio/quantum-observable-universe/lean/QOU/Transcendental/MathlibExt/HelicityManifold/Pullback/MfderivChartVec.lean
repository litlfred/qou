import QOU.Transcendental.MathlibExt.HelicityManifold.Pullback.ContDiffOnInCharts

/-!
# The pull-back of a potential: `mfderiv_chartVec`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `mfderiv_chartVec`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

variable [IsManifold I ∞ M] [IsManifold J ∞ N]

/-- The derivative of `φ`, in the charts. -/
lemma mfderiv_chartVec {φ : M → N} (hφ : ContMDiff I J 2 φ) {x₀ : M} {y₀ : N} {u : E3}
    (hu : u ∈ chartDom I J φ x₀ y₀) (v : E3) :
    (mfderiv I J φ ((extChartAt I x₀).symm u) (chartVec x₀ u v) : E3) =
      chartVec (I := J) y₀ (inCharts I J φ x₀ y₀ u)
        (fderivWithin ℝ (inCharts I J φ x₀ y₀) (range I) u v) := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  haveI : IsManifold J 1 N := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  let x := (extChartAt I x₀).symm u
  have h1 : HasMFDerivWithinAt 𝓘(ℝ, E3) I (extChartAt I x₀).symm (range I) u
      (mfderivWithin 𝓘(ℝ, E3) I (extChartAt I x₀).symm (range I) u) :=
    (mdifferentiableWithinAt_extChartAt_symm hu.1).hasMFDerivWithinAt
  have h2 : HasMFDerivAt I J φ x (mfderiv I J φ x) :=
    ((hφ x).mdifferentiableAt (by norm_num)).hasMFDerivAt
  have h3 : HasMFDerivAt J 𝓘(ℝ, E3) (extChartAt J y₀) (φ x)
      (mfderiv J 𝓘(ℝ, E3) (extChartAt J y₀) (φ x)) :=
    (mdifferentiableAt_extChartAt (by
      have := hu.2
      rwa [mem_setOf_eq, extChartAt_source] at this)).hasMFDerivAt
  let L : E3 →L[ℝ] E3 := (mfderiv J 𝓘(ℝ, E3) (extChartAt J y₀) (φ x)).comp
    ((mfderiv I J φ x).comp (mfderivWithin 𝓘(ℝ, E3) I (extChartAt I x₀).symm (range I) u))
  have h4 : HasFDerivWithinAt (inCharts I J φ x₀ y₀) L (range I) u :=
    (h3.comp_hasMFDerivWithinAt u (h2.comp_hasMFDerivWithinAt u h1)).hasFDerivWithinAt
  have h5 := h4.fderivWithin (I.uniqueDiffOn u (extChartAt_target_subset_range x₀ hu.1))
  have h6 := chartVec_mfderiv_source (J := J) hu.2 (mfderiv I J φ x (chartVec x₀ u v) : E3)
  refine h6.symm.trans ?_
  exact congrArg (fun T : E3 →L[ℝ] E3 => (chartVec (I := J) y₀ (inCharts I J φ x₀ y₀ u) (T v) : E3))
    h5.symm

end

end MathlibExt.HelicityManifold
