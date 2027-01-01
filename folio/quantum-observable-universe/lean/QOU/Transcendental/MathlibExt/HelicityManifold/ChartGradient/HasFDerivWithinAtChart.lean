import QOU.Transcendental.MathlibExt.HelicityManifold.ChartGradient.ContinuousOnDVec

/-!
# Gradients in a box are orthogonal to a curl: `hasFDerivWithinAt_chart`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `hasFDerivWithinAt_chart`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable [IsManifold I ∞ M]

/-- The derivative of a function in the chart. -/
lemma hasFDerivWithinAt_chart {g : M → ℝ} {θ : OneForm I M}
    (hg : ∀ x, HasMFDerivAt I 𝓘(ℝ, ℝ) g x (θ x)) (x₀ : M) {u : E3}
    (hu : u ∈ (extChartAt I x₀).target) :
    HasFDerivWithinAt (fun u => g ((extChartAt I x₀).symm u)) (rowForm (coeffVec θ x₀ u)) (range I)
      u := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  have h1 : HasMFDerivWithinAt 𝓘(ℝ, E3) I (extChartAt I x₀).symm (range I) u
      (mfderivWithin 𝓘(ℝ, E3) I (extChartAt I x₀).symm (range I) u) :=
    (mdifferentiableWithinAt_extChartAt_symm hu).hasMFDerivWithinAt
  have h2 := ((hg ((extChartAt I x₀).symm u)).comp_hasMFDerivWithinAt u h1).hasFDerivWithinAt
  refine h2.congr_fderiv ?_
  ext v
  exact ((rowForm_apply _ _).trans (form_chartVec θ x₀ u v).symm).symm

end

end MathlibExt.HelicityManifold
